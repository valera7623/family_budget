import 'dart:async';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_repository.dart';
import 'package:family_budget/features/budgets/domain/budget_rules.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_repository.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/domain/goal_repository.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:family_budget/features/recurring/domain/recurring_repository.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:family_budget/features/recurring/domain/recurring_reminder.dart';
import 'package:family_budget/features/recurring/domain/reminder_gateway.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/settings_repository.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';

class FakeCategoryRepository implements CategoryRepository {
  FakeCategoryRepository(List<Category> categories, {Set<int> usedIds = const {}})
    : _items = [...categories],
      _usedIds = {...usedIds} {
    _nextId = _items.fold<int>(0, (maxId, item) => item.id > maxId ? item.id : maxId) + 1;
  }

  final List<Category> _items;
  final Set<int> _usedIds;
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  @override
  Stream<List<Category>> watchAll() {
    return Stream<List<Category>>.multi((listener) {
      listener.add(_sorted());
      final subscription = _changes.stream.listen((_) => listener.add(_sorted()));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<Category?> findById(int id) async => _find(id);

  @override
  Future<int> add(CategoryDraft draft) async {
    final name = normalizeCategoryName(draft.name);
    ensureCatalogSelection(iconKey: draft.iconKey, colorValue: draft.colorValue);
    _ensureUnique(name, draft.kind, null);
    final nextOrder = _items.fold<int>(
      -1,
      (maxOrder, item) => item.sortOrder > maxOrder ? item.sortOrder : maxOrder,
    );
    final id = _nextId++;
    _items.add(
      Category(
        id: id,
        name: name,
        kind: draft.kind,
        colorValue: draft.colorValue,
        iconKey: draft.iconKey,
        isDefault: false,
        sortOrder: nextOrder + 1,
      ),
    );
    _notify();
    return id;
  }

  @override
  Future<void> update(Category category) async {
    final existing = _find(category.id);
    if (existing == null) {
      throw const InvalidCategoryException('Категория не найдена');
    }
    final name = normalizeCategoryName(category.name);
    ensureCatalogSelection(iconKey: category.iconKey, colorValue: category.colorValue);
    _ensureUnique(name, existing.kind, existing.id);
    final index = _items.indexWhere((item) => item.id == category.id);
    _items[index] = Category(
      id: existing.id,
      name: name,
      kind: existing.kind,
      colorValue: category.colorValue,
      iconKey: category.iconKey,
      isDefault: existing.isDefault,
      sortOrder: existing.sortOrder,
    );
    _notify();
  }

  @override
  Future<void> delete(int id) async {
    final existing = _find(id);
    if (existing == null) {
      throw const InvalidCategoryException('Категория не найдена');
    }
    if (existing.isDefault) {
      throw const InvalidCategoryException('Предустановленную категорию нельзя удалить');
    }
    if (_usedIds.contains(id)) {
      throw const InvalidCategoryException('Категория используется в операциях');
    }
    _items.removeWhere((item) => item.id == id);
    _notify();
  }

  Category? _find(int id) {
    for (final category in _items) {
      if (category.id == id) return category;
    }
    return null;
  }

  void _ensureUnique(String name, CashFlowType kind, int? exceptId) {
    final duplicate = _items.any(
      (item) =>
          item.id != exceptId &&
          item.kind == kind &&
          item.name.toLowerCase() == name.toLowerCase(),
    );
    if (duplicate) {
      throw const InvalidCategoryException('Категория с таким названием уже есть');
    }
  }

  List<Category> _sorted() {
    final copy = [..._items]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return List.unmodifiable(copy);
  }

  List<Category> stored() => [..._items];

  void replaceStored(List<Category> next) {
    _items
      ..clear()
      ..addAll(next);
    _nextId = _items.fold<int>(0, (maxId, item) => item.id > maxId ? item.id : maxId) + 1;
    _notify();
  }

  void _notify() {
    if (!_changes.isClosed) _changes.add(null);
  }
}

class FakeTransactionRepository implements TransactionRepository {
  FakeTransactionRepository({required this.categories});

  final List<Category> categories;
  final List<FinanceTransaction> _items = [];
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  @override
  Stream<List<FinanceTransaction>> watchAll() {
    return Stream<List<FinanceTransaction>>.multi((listener) {
      listener.add(_all());
      final subscription = _changes.stream.listen((_) => listener.add(_all()));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Stream<List<FinanceTransaction>> watchByMonth(DateTime month) {
    return Stream<List<FinanceTransaction>>.multi((listener) {
      listener.add(_month(month));
      final subscription = _changes.stream.listen((_) => listener.add(_month(month)));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<FinanceTransaction?> findById(int id) async {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  @override
  Future<int> add(TransactionDraft draft) async {
    _validate(draft.categoryId, draft.type, draft.amountKopecks);
    final id = _nextId++;
    _items.add(
      FinanceTransaction(
        id: id,
        type: draft.type,
        amountKopecks: draft.amountKopecks,
        categoryId: draft.categoryId,
        date: dateOnly(draft.date),
        comment: normalizeComment(draft.comment),
        receiptPhotoPath: normalizeReceiptPath(draft.receiptPhotoPath),
      ),
    );
    _notify();
    return id;
  }

  @override
  Future<void> update(FinanceTransaction transaction) async {
    _validate(transaction.categoryId, transaction.type, transaction.amountKopecks);
    final index = _items.indexWhere((item) => item.id == transaction.id);
    if (index < 0) {
      throw const InvalidTransactionException('Операция не найдена');
    }
    _items[index] = FinanceTransaction(
      id: transaction.id,
      type: transaction.type,
      amountKopecks: transaction.amountKopecks,
      categoryId: transaction.categoryId,
      date: dateOnly(transaction.date),
      comment: normalizeComment(transaction.comment),
      receiptPhotoPath: normalizeReceiptPath(transaction.receiptPhotoPath),
    );
    _notify();
  }

  @override
  Future<void> delete(int id) async {
    _items.removeWhere((item) => item.id == id);
    _notify();
  }

  void _validate(int categoryId, CashFlowType type, int amountKopecks) {
    ensureValidTransaction(
      amountKopecks: amountKopecks,
      category: _category(categoryId),
      type: type,
    );
  }

  Category? _category(int id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  List<FinanceTransaction> _all() {
    return [..._items]..sort(compareTransactionsDesc);
  }

  List<FinanceTransaction> _month(DateTime month) {
    final start = monthStartKey(month);
    final end = monthEndKey(month);
    return _items.where((item) {
      final key = dateKeyOf(item.date);
      return key >= start && key <= end;
    }).toList()..sort(compareTransactionsDesc);
  }

  List<FinanceTransaction> stored() => [..._items];

  void replaceStored(List<FinanceTransaction> next) {
    _items
      ..clear()
      ..addAll(next);
    _nextId = _items.fold<int>(0, (maxId, item) => item.id > maxId ? item.id : maxId) + 1;
    _notify();
  }

  void _notify() {
    if (!_changes.isClosed) _changes.add(null);
  }
}

class FakeBudgetRepository implements BudgetRepository {
  FakeBudgetRepository({required this.categories});

  final List<Category> categories;
  final List<BudgetLimit> _items = [];
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  @override
  Stream<List<BudgetLimit>> watchMonth(DateTime month) {
    return Stream<List<BudgetLimit>>.multi((listener) {
      listener.add(_month(month));
      final subscription = _changes.stream.listen((_) => listener.add(_month(month)));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<BudgetLimit?> findFor(int categoryId, int year, int month) async {
    for (final item in _items) {
      if (item.categoryId == categoryId && item.year == year && item.month == month) return item;
    }
    return null;
  }

  @override
  Future<int> save(BudgetDraft draft) async {
    ensureValidBudget(
      limitKopecks: draft.limitKopecks,
      category: _category(draft.categoryId),
      year: draft.year,
      month: draft.month,
    );
    final index = _items.indexWhere(
      (item) => item.categoryId == draft.categoryId && item.year == draft.year && item.month == draft.month,
    );
    if (index >= 0) {
      final id = _items[index].id;
      _items[index] = BudgetLimit(
        id: id,
        categoryId: draft.categoryId,
        year: draft.year,
        month: draft.month,
        limitKopecks: draft.limitKopecks,
      );
      _notify();
      return id;
    }
    final id = _nextId++;
    _items.add(
      BudgetLimit(
        id: id,
        categoryId: draft.categoryId,
        year: draft.year,
        month: draft.month,
        limitKopecks: draft.limitKopecks,
      ),
    );
    _notify();
    return id;
  }

  @override
  Future<void> delete(int id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index < 0) {
      throw const InvalidBudgetException('Лимит не найден');
    }
    _items.removeAt(index);
    _notify();
  }

  Category? _category(int id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  List<BudgetLimit> _month(DateTime month) {
    return List.unmodifiable(
      _items.where((item) => item.year == month.year && item.month == month.month),
    );
  }

  List<BudgetLimit> stored() => [..._items];

  void replaceStored(List<BudgetLimit> next) {
    _items
      ..clear()
      ..addAll(next);
    _nextId = _items.fold<int>(0, (maxId, item) => item.id > maxId ? item.id : maxId) + 1;
    _notify();
  }

  void _notify() {
    if (!_changes.isClosed) _changes.add(null);
  }
}

class FakeRecurringRepository implements RecurringRepository {
  FakeRecurringRepository({required this.categories});

  final List<Category> categories;
  final List<RecurringRule> _items = [];
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  @override
  Stream<List<RecurringRule>> watchAll() {
    return Stream<List<RecurringRule>>.multi((listener) {
      listener.add(_sorted());
      final subscription = _changes.stream.listen((_) => listener.add(_sorted()));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<List<RecurringRule>> loadAll() async => _sorted();

  @override
  Future<RecurringRule?> findById(int id) async => _find(id);

  @override
  Future<int> add(RecurringDraft draft) async {
    final name = normalizeRecurringName(draft.name);
    ensureValidRecurring(
      amountKopecks: draft.amountKopecks,
      dayOfMonth: draft.dayOfMonth,
      category: _category(draft.categoryId),
      type: draft.type,
    );
    final id = _nextId++;
    _items.add(
      RecurringRule(
        id: id,
        type: draft.type,
        amountKopecks: draft.amountKopecks,
        categoryId: draft.categoryId,
        comment: name,
        dayOfMonth: draft.dayOfMonth,
        confirmMode: draft.confirmMode,
        isActive: draft.isActive,
        lastAppliedYear: null,
        lastAppliedMonth: null,
      ),
    );
    _notify();
    return id;
  }

  @override
  Future<void> update(RecurringRule rule) async {
    final existing = _find(rule.id);
    if (existing == null) {
      throw const InvalidRecurringException('Правило не найдено');
    }
    final name = normalizeRecurringName(rule.comment ?? '');
    ensureValidRecurring(
      amountKopecks: rule.amountKopecks,
      dayOfMonth: rule.dayOfMonth,
      category: _category(rule.categoryId),
      type: rule.type,
    );
    final index = _items.indexWhere((item) => item.id == rule.id);
    _items[index] = RecurringRule(
      id: existing.id,
      type: rule.type,
      amountKopecks: rule.amountKopecks,
      categoryId: rule.categoryId,
      comment: name,
      dayOfMonth: rule.dayOfMonth,
      confirmMode: rule.confirmMode,
      isActive: rule.isActive,
      lastAppliedYear: existing.lastAppliedYear,
      lastAppliedMonth: existing.lastAppliedMonth,
    );
    _notify();
  }

  @override
  Future<void> delete(int id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index < 0) {
      throw const InvalidRecurringException('Правило не найдено');
    }
    _items.removeAt(index);
    _notify();
  }

  @override
  Future<void> markApplied(int id, int year, int month) async {
    final existing = _find(id);
    if (existing == null) {
      throw const InvalidRecurringException('Правило не найдено');
    }
    final index = _items.indexWhere((item) => item.id == id);
    _items[index] = RecurringRule(
      id: existing.id,
      type: existing.type,
      amountKopecks: existing.amountKopecks,
      categoryId: existing.categoryId,
      comment: existing.comment,
      dayOfMonth: existing.dayOfMonth,
      confirmMode: existing.confirmMode,
      isActive: existing.isActive,
      lastAppliedYear: year,
      lastAppliedMonth: month,
    );
    _notify();
  }

  RecurringRule? _find(int id) {
    for (final rule in _items) {
      if (rule.id == id) return rule;
    }
    return null;
  }

  Category? _category(int id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  List<RecurringRule> _sorted() {
    final copy = [..._items]..sort(compareRecurringRules);
    return List.unmodifiable(copy);
  }

  List<RecurringRule> stored() => [..._items];

  void replaceStored(List<RecurringRule> next) {
    _items
      ..clear()
      ..addAll(next);
    _nextId = _items.fold<int>(0, (maxId, item) => item.id > maxId ? item.id : maxId) + 1;
    _notify();
  }

  void _notify() {
    if (!_changes.isClosed) _changes.add(null);
  }
}

class FakeGoalRepository implements GoalRepository {
  final List<SavingsGoal> _goals = [];
  final List<GoalContribution> _contributions = [];
  final _changes = StreamController<void>.broadcast();
  var _nextGoalId = 1;
  var _nextContributionId = 1;

  @override
  Stream<List<SavingsGoal>> watchAll() {
    return Stream<List<SavingsGoal>>.multi((listener) {
      listener.add(_sortedGoals());
      final subscription = _changes.stream.listen((_) => listener.add(_sortedGoals()));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<SavingsGoal?> findById(int id) async => _goal(id);

  @override
  Future<int> add(GoalDraft draft) async {
    final name = normalizeGoalName(draft.name);
    ensureValidTarget(draft.targetKopecks);
    final id = _nextGoalId++;
    _goals.add(
      SavingsGoal(
        id: id,
        name: name,
        targetKopecks: draft.targetKopecks,
        savedKopecks: 0,
        deadline: draft.deadline == null
            ? null
            : DateTime(draft.deadline!.year, draft.deadline!.month, draft.deadline!.day),
        createdAt: DateTime.now(),
      ),
    );
    _notify();
    return id;
  }

  @override
  Future<void> update({
    required int id,
    required String name,
    required int targetKopecks,
    required DateTime? deadline,
  }) async {
    final existing = _goal(id);
    if (existing == null) throw const InvalidGoalException('Цель не найдена');
    ensureValidTarget(targetKopecks);
    _replace(
      existing,
      SavingsGoal(
        id: existing.id,
        name: normalizeGoalName(name),
        targetKopecks: targetKopecks,
        savedKopecks: existing.savedKopecks,
        deadline: deadline == null ? null : DateTime(deadline.year, deadline.month, deadline.day),
        createdAt: existing.createdAt,
      ),
    );
  }

  @override
  Future<void> delete(int id) async {
    if (_goal(id) == null) throw const InvalidGoalException('Цель не найдена');
    _goals.removeWhere((goal) => goal.id == id);
    _contributions.removeWhere((item) => item.goalId == id);
    _notify();
  }

  @override
  Stream<List<GoalContribution>> watchContributions(int goalId) {
    return Stream<List<GoalContribution>>.multi((listener) {
      listener.add(_sortedContributions(goalId));
      final subscription = _changes.stream.listen((_) => listener.add(_sortedContributions(goalId)));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<int> contribute(ContributionDraft draft) async {
    final existing = _goal(draft.goalId);
    if (existing == null) throw const InvalidGoalException('Цель не найдена');
    ensureValidContribution(draft.amountKopecks);
    final id = _nextContributionId++;
    _contributions.add(
      GoalContribution(
        id: id,
        goalId: draft.goalId,
        amountKopecks: draft.amountKopecks,
        date: DateTime(draft.date.year, draft.date.month, draft.date.day),
        comment: normalizeGoalComment(draft.comment),
      ),
    );
    _replace(
      existing,
      SavingsGoal(
        id: existing.id,
        name: existing.name,
        targetKopecks: existing.targetKopecks,
        savedKopecks: existing.savedKopecks + draft.amountKopecks,
        deadline: existing.deadline,
        createdAt: existing.createdAt,
      ),
    );
    return id;
  }

  @override
  Future<void> deleteContribution(int id) async {
    final index = _contributions.indexWhere((item) => item.id == id);
    if (index < 0) throw const InvalidGoalException('Пополнение не найдено');
    final contribution = _contributions.removeAt(index);
    final existing = _goal(contribution.goalId);
    if (existing != null) {
      final next = existing.savedKopecks - contribution.amountKopecks;
      _replace(
        existing,
        SavingsGoal(
          id: existing.id,
          name: existing.name,
          targetKopecks: existing.targetKopecks,
          savedKopecks: next < 0 ? 0 : next,
          deadline: existing.deadline,
          createdAt: existing.createdAt,
        ),
      );
      return;
    }
    _notify();
  }

  SavingsGoal? _goal(int id) {
    for (final goal in _goals) {
      if (goal.id == id) return goal;
    }
    return null;
  }

  void _replace(SavingsGoal existing, SavingsGoal next) {
    final index = _goals.indexWhere((goal) => goal.id == existing.id);
    _goals[index] = next;
    _notify();
  }

  List<SavingsGoal> _sortedGoals() {
    final copy = [..._goals]..sort(compareGoals);
    return List.unmodifiable(copy);
  }

  List<GoalContribution> _sortedContributions(int goalId) {
    final copy = _contributions.where((item) => item.goalId == goalId).toList()
      ..sort((a, b) {
        final byDate = b.date.compareTo(a.date);
        if (byDate != 0) return byDate;
        return b.id.compareTo(a.id);
      });
    return List.unmodifiable(copy);
  }

  List<SavingsGoal> storedGoals() => [..._goals];

  List<GoalContribution> storedContributions() => [..._contributions];

  void replaceStored(List<SavingsGoal> goals, List<GoalContribution> contributions) {
    _goals
      ..clear()
      ..addAll(goals);
    _contributions
      ..clear()
      ..addAll(contributions);
    _nextGoalId = _goals.fold<int>(0, (maxId, item) => item.id > maxId ? item.id : maxId) + 1;
    _nextContributionId = _contributions.fold<int>(
      0,
      (maxId, item) => item.id > maxId ? item.id : maxId,
    ) + 1;
    _notify();
  }

  void _notify() {
    if (!_changes.isClosed) _changes.add(null);
  }
}

class FakeSettingsRepository implements SettingsRepository {
  AppThemePreference current = AppThemePreference.system;
  bool remindersEnabled = true;
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<AppThemePreference> watchTheme() {
    return Stream<AppThemePreference>.multi((listener) {
      listener.add(current);
      final subscription = _changes.stream.listen((_) => listener.add(current));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<void> setTheme(AppThemePreference preference) async {
    current = preference;
    if (!_changes.isClosed) _changes.add(null);
  }

  @override
  Stream<bool> watchReminders() {
    return Stream<bool>.multi((listener) {
      listener.add(remindersEnabled);
      final subscription = _changes.stream.listen((_) => listener.add(remindersEnabled));
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<void> setReminders(bool enabled) async {
    remindersEnabled = enabled;
    if (!_changes.isClosed) _changes.add(null);
  }
}

class FakeReminderGateway implements ReminderGateway {
  List<PlannedReminder> scheduled = const [];

  @override
  Future<void> sync(List<PlannedReminder> reminders) async {
    scheduled = List.unmodifiable(reminders);
  }
}
