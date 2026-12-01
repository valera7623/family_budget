import 'dart:convert';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_rules.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';

const ledgerFormat = 'family-budget';
const ledgerVersion = 1;

class InvalidBackupException implements Exception {
  const InvalidBackupException(this.message);

  final String message;

  @override
  String toString() => message;
}

String encodeLedger(LedgerSnapshot snapshot) {
  final categories = [...snapshot.categories]..sort((a, b) => a.id.compareTo(b.id));
  final transactions = [...snapshot.transactions]..sort((a, b) => a.id.compareTo(b.id));
  final budgets = [...snapshot.budgets]..sort((a, b) => a.id.compareTo(b.id));
  final recurring = [...snapshot.recurring]..sort((a, b) => a.id.compareTo(b.id));
  final goals = [...snapshot.goals]..sort((a, b) => a.id.compareTo(b.id));
  final contributions = [...snapshot.contributions]..sort((a, b) => a.id.compareTo(b.id));
  return JsonEncoder.withIndent('  ').convert({
    'format': ledgerFormat,
    'version': ledgerVersion,
    'theme': snapshot.theme.name,
    'reminders': snapshot.remindersEnabled,
    'categories': [
      for (final item in categories)
        {
          'id': item.id,
          'name': item.name,
          'kind': item.kind.name,
          'color': item.colorValue,
          'icon': item.iconKey,
          'default': item.isDefault,
          'order': item.sortOrder,
        },
    ],
    'transactions': [
      for (final item in transactions)
        {
          'id': item.id,
          'type': item.type.name,
          'amount': item.amountKopecks,
          'categoryId': item.categoryId,
          'date': _dateText(item.date),
          'comment': item.comment,
          if (item.receiptPhotoPath != null) 'receipt': item.receiptPhotoPath,
        },
    ],
    'budgets': [
      for (final item in budgets)
        {
          'id': item.id,
          'categoryId': item.categoryId,
          'year': item.year,
          'month': item.month,
          'limit': item.limitKopecks,
        },
    ],
    'recurring': [
      for (final item in recurring)
        {
          'id': item.id,
          'type': item.type.name,
          'amount': item.amountKopecks,
          'categoryId': item.categoryId,
          'name': item.comment,
          'day': item.dayOfMonth,
          'mode': item.confirmMode.name,
          'active': item.isActive,
          'lastYear': item.lastAppliedYear,
          'lastMonth': item.lastAppliedMonth,
        },
    ],
    'goals': [
      for (final item in goals)
        {
          'id': item.id,
          'name': item.name,
          'target': item.targetKopecks,
          'saved': item.savedKopecks,
          'deadline': item.deadline == null ? null : _dateText(item.deadline!),
          'createdAt': item.createdAt.toIso8601String(),
        },
    ],
    'contributions': [
      for (final item in contributions)
        {
          'id': item.id,
          'goalId': item.goalId,
          'amount': item.amountKopecks,
          'date': _dateText(item.date),
          'comment': item.comment,
        },
    ],
  });
}

LedgerSnapshot decodeLedger(String json) {
  final Object? decoded;
  try {
    decoded = jsonDecode(json);
  } on FormatException {
    throw const InvalidBackupException('Не удалось прочитать JSON');
  }
  final root = _map(decoded);
  if (root['format'] != ledgerFormat || root['version'] != ledgerVersion) {
    throw const InvalidBackupException('Этот файл создан другой версией приложения');
  }
  try {
    final categories = _categories(_list(root['categories']));
    final byId = {for (final category in categories) category.id: category};
    final goals = _goals(_list(root['goals']));
    final contributions = _contributions(_list(root['contributions']), goals);
    return LedgerSnapshot(
      theme: _theme(root['theme']),
      remindersEnabled: root['reminders'] == null ? true : _bool(root['reminders']),
      categories: categories,
      transactions: _transactions(_list(root['transactions']), byId),
      budgets: _budgets(_list(root['budgets']), byId),
      recurring: _recurring(_list(root['recurring']), byId),
      goals: _withSaved(goals, contributions),
      contributions: contributions,
    );
  } on InvalidBackupException {
    rethrow;
  } on InvalidCategoryException catch (error) {
    throw InvalidBackupException(error.message);
  } on InvalidTransactionException catch (error) {
    throw InvalidBackupException(error.message);
  } on InvalidBudgetException catch (error) {
    throw InvalidBackupException(error.message);
  } on InvalidRecurringException catch (error) {
    throw InvalidBackupException(error.message);
  } on InvalidGoalException catch (error) {
    throw InvalidBackupException(error.message);
  }
}

List<SavingsGoal> _withSaved(List<SavingsGoal> goals, List<GoalContribution> contributions) {
  final saved = <int, int>{};
  for (final item in contributions) {
    saved.update(item.goalId, (value) => value + item.amountKopecks, ifAbsent: () => item.amountKopecks);
  }
  return [
    for (final goal in goals)
      SavingsGoal(
        id: goal.id,
        name: goal.name,
        targetKopecks: goal.targetKopecks,
        savedKopecks: saved[goal.id] ?? 0,
        deadline: goal.deadline,
        createdAt: goal.createdAt,
      ),
  ];
}

AppThemePreference _theme(Object? value) {
  for (final theme in AppThemePreference.values) {
    if (theme.name == value) return theme;
  }
  throw const InvalidBackupException('Файл повреждён');
}

List<Category> _categories(List<Object?> rows) {
  final items = <Category>[];
  final ids = <int>{};
  for (final row in rows) {
    final json = _map(row);
    final id = _id(json['id']);
    if (!ids.add(id)) throw const InvalidBackupException('Файл повреждён');
    final kind = _flow(json['kind']);
    final name = normalizeCategoryName(_text(json['name']));
    final icon = _text(json['icon']);
    final color = _int(json['color']);
    ensureCatalogSelection(iconKey: icon, colorValue: color);
    final duplicate = items.any(
      (item) => item.kind == kind && item.name.toLowerCase() == name.toLowerCase(),
    );
    if (duplicate) throw const InvalidBackupException('Категория с таким названием уже есть');
    items.add(
      Category(
        id: id,
        name: name,
        kind: kind,
        colorValue: color,
        iconKey: icon,
        isDefault: _bool(json['default']),
        sortOrder: _int(json['order']),
      ),
    );
  }
  return items;
}

List<FinanceTransaction> _transactions(List<Object?> rows, Map<int, Category> categories) {
  final items = <FinanceTransaction>[];
  final ids = <int>{};
  for (final row in rows) {
    final json = _map(row);
    final id = _id(json['id']);
    if (!ids.add(id)) throw const InvalidBackupException('Файл повреждён');
    final type = _flow(json['type']);
    final amount = _amount(json['amount']);
    final categoryId = _id(json['categoryId']);
    ensureValidTransaction(amountKopecks: amount, category: categories[categoryId], type: type);
    items.add(
      FinanceTransaction(
        id: id,
        type: type,
        amountKopecks: amount,
        categoryId: categoryId,
        date: _date(json['date']),
        comment: normalizeComment(_optionalText(json['comment'])),
        receiptPhotoPath: normalizeReceiptPath(_optionalText(json['receipt'])),
      ),
    );
  }
  return items;
}

List<BudgetLimit> _budgets(List<Object?> rows, Map<int, Category> categories) {
  final items = <BudgetLimit>[];
  final ids = <int>{};
  final slots = <String>{};
  for (final row in rows) {
    final json = _map(row);
    final id = _id(json['id']);
    if (!ids.add(id)) throw const InvalidBackupException('Файл повреждён');
    final categoryId = _id(json['categoryId']);
    final year = _int(json['year']);
    final month = _int(json['month']);
    final limit = _amount(json['limit']);
    ensureValidBudget(
      limitKopecks: limit,
      category: categories[categoryId],
      year: year,
      month: month,
    );
    if (!slots.add('$categoryId-$year-$month')) {
      throw const InvalidBackupException('Лимит для категории уже задан');
    }
    items.add(
      BudgetLimit(id: id, categoryId: categoryId, year: year, month: month, limitKopecks: limit),
    );
  }
  return items;
}

List<RecurringRule> _recurring(List<Object?> rows, Map<int, Category> categories) {
  final items = <RecurringRule>[];
  final ids = <int>{};
  for (final row in rows) {
    final json = _map(row);
    final id = _id(json['id']);
    if (!ids.add(id)) throw const InvalidBackupException('Файл повреждён');
    final type = _flow(json['type']);
    final amount = _amount(json['amount']);
    final categoryId = _id(json['categoryId']);
    final day = _int(json['day']);
    ensureValidRecurring(
      amountKopecks: amount,
      dayOfMonth: day,
      category: categories[categoryId],
      type: type,
    );
    final lastYear = _optionalInt(json['lastYear']);
    final lastMonth = _optionalInt(json['lastMonth']);
    if ((lastYear == null) != (lastMonth == null)) {
      throw const InvalidBackupException('Файл повреждён');
    }
    if (lastMonth != null && (lastMonth < 1 || lastMonth > 12)) {
      throw const InvalidBackupException('Файл повреждён');
    }
    items.add(
      RecurringRule(
        id: id,
        type: type,
        amountKopecks: amount,
        categoryId: categoryId,
        comment: normalizeRecurringName(_text(json['name'])),
        dayOfMonth: day,
        confirmMode: _mode(json['mode']),
        isActive: _bool(json['active']),
        lastAppliedYear: lastYear,
        lastAppliedMonth: lastMonth,
      ),
    );
  }
  return items;
}

List<SavingsGoal> _goals(List<Object?> rows) {
  final items = <SavingsGoal>[];
  final ids = <int>{};
  for (final row in rows) {
    final json = _map(row);
    final id = _id(json['id']);
    if (!ids.add(id)) throw const InvalidBackupException('Файл повреждён');
    final target = _int(json['target']);
    ensureValidTarget(target);
    final deadline = json['deadline'] == null ? null : _date(json['deadline']);
    items.add(
      SavingsGoal(
        id: id,
        name: normalizeGoalName(_text(json['name'])),
        targetKopecks: target,
        savedKopecks: 0,
        deadline: deadline,
        createdAt: _timestamp(json['createdAt']),
      ),
    );
  }
  return items;
}

List<GoalContribution> _contributions(List<Object?> rows, List<SavingsGoal> goals) {
  final goalIds = {for (final goal in goals) goal.id};
  final items = <GoalContribution>[];
  final ids = <int>{};
  for (final row in rows) {
    final json = _map(row);
    final id = _id(json['id']);
    if (!ids.add(id)) throw const InvalidBackupException('Файл повреждён');
    final goalId = _id(json['goalId']);
    if (!goalIds.contains(goalId)) throw const InvalidBackupException('Пополнение без цели');
    final amount = _amount(json['amount']);
    ensureValidContribution(amount);
    items.add(
      GoalContribution(
        id: id,
        goalId: goalId,
        amountKopecks: amount,
        date: _date(json['date']),
        comment: normalizeGoalComment(_optionalText(json['comment'])),
      ),
    );
  }
  return items;
}

Map<String, dynamic> _map(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, item) => MapEntry(key.toString(), item));
  }
  throw const InvalidBackupException('Файл повреждён');
}

List<Object?> _list(Object? value) {
  if (value is List) return value;
  throw const InvalidBackupException('Файл повреждён');
}

int _id(Object? value) {
  final id = _int(value);
  if (id <= 0) throw const InvalidBackupException('Файл повреждён');
  return id;
}

int _amount(Object? value) {
  final amount = _int(value);
  if (amount <= 0 || amount > maxAmountKopecks) {
    throw const InvalidBackupException('Укажите сумму больше нуля');
  }
  return amount;
}

int _int(Object? value) {
  if (value is int) return value;
  throw const InvalidBackupException('Файл повреждён');
}

int? _optionalInt(Object? value) {
  if (value == null) return null;
  return _int(value);
}

bool _bool(Object? value) {
  if (value is bool) return value;
  throw const InvalidBackupException('Файл повреждён');
}

String _text(Object? value) {
  if (value is String) return value;
  throw const InvalidBackupException('Файл повреждён');
}

String? _optionalText(Object? value) {
  if (value == null) return null;
  return _text(value);
}

CashFlowType _flow(Object? value) {
  for (final type in CashFlowType.values) {
    if (type.name == value) return type;
  }
  throw const InvalidBackupException('Файл повреждён');
}

RecurringConfirmMode _mode(Object? value) {
  for (final mode in RecurringConfirmMode.values) {
    if (mode.name == value) return mode;
  }
  throw const InvalidBackupException('Файл повреждён');
}

DateTime _date(Object? value) {
  final text = _text(value);
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(text);
  if (match == null) throw const InvalidBackupException('Файл повреждён');
  final year = int.parse(match.group(1)!);
  final month = int.parse(match.group(2)!);
  final day = int.parse(match.group(3)!);
  final date = DateTime(year, month, day);
  if (date.year != year || date.month != month || date.day != day) {
    throw const InvalidBackupException('Файл повреждён');
  }
  return date;
}

DateTime _timestamp(Object? value) {
  final text = _text(value);
  final parsed = DateTime.tryParse(text);
  if (parsed == null) throw const InvalidBackupException('Файл повреждён');
  return parsed;
}

String _dateText(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}
