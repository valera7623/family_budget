import 'package:isar_community/isar.dart';

import 'package:family_budget/features/budgets/data/budget_limit_record.dart';
import 'package:family_budget/features/budgets/data/budget_mapper.dart';
import 'package:family_budget/features/budgets/domain/budget_limit.dart';
import 'package:family_budget/features/budgets/domain/budget_repository.dart';
import 'package:family_budget/features/budgets/domain/budget_rules.dart';
import 'package:family_budget/features/categories/data/category_mapper.dart';
import 'package:family_budget/features/categories/data/category_record.dart';

class IsarBudgetRepository implements BudgetRepository {
  IsarBudgetRepository(this._isar);

  final Isar _isar;

  @override
  Stream<List<BudgetLimit>> watchMonth(DateTime month) {
    return _isar.budgetLimitRecords
        .filter()
        .yearEqualTo(month.year)
        .monthEqualTo(month.month)
        .watch(fireImmediately: true)
        .map((rows) => [for (final row in rows) toBudgetLimit(row)]);
  }

  @override
  Future<BudgetLimit?> findFor(int categoryId, int year, int month) async {
    final row = await _isar.budgetLimitRecords.getByCategoryIdYearMonth(categoryId, year, month);
    if (row == null) return null;
    return toBudgetLimit(row);
  }

  @override
  Future<int> save(BudgetDraft draft) {
    return _isar.writeTxn(() async {
      final categoryRow = await _isar.categoryRecords.get(draft.categoryId);
      ensureValidBudget(
        limitKopecks: draft.limitKopecks,
        category: categoryRow == null ? null : toCategory(categoryRow),
        year: draft.year,
        month: draft.month,
      );
      final existing = await _isar.budgetLimitRecords.getByCategoryIdYearMonth(
        draft.categoryId,
        draft.year,
        draft.month,
      );
      final record = existing ?? BudgetLimitRecord()
        ..categoryId = draft.categoryId
        ..year = draft.year
        ..month = draft.month;
      record.limitKopecks = draft.limitKopecks;
      return _isar.budgetLimitRecords.put(record);
    });
  }

  @override
  Future<void> delete(int id) {
    return _isar.writeTxn(() async {
      final existing = await _isar.budgetLimitRecords.get(id);
      if (existing == null) {
        throw const InvalidBudgetException('Лимит не найден');
      }
      await _isar.budgetLimitRecords.delete(id);
    });
  }
}
