import 'package:isar_community/isar.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/budgets/data/budget_limit_record.dart';
import 'package:family_budget/features/recurring/data/recurring_rule_record.dart';
import 'package:family_budget/features/categories/data/category_mapper.dart';
import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_repository.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/transactions/data/transaction_record.dart';

class IsarCategoryRepository implements CategoryRepository {
  IsarCategoryRepository(this._isar);

  final Isar _isar;

  @override
  Stream<List<Category>> watchAll() {
    return _isar.categoryRecords.where().watch(fireImmediately: true).map((rows) {
      final categories = [for (final row in rows) toCategory(row)]
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return categories;
    });
  }

  @override
  Future<Category?> findById(int id) async {
    final row = await _isar.categoryRecords.get(id);
    if (row == null) return null;
    return toCategory(row);
  }

  @override
  Future<int> add(CategoryDraft draft) {
    return _isar.writeTxn(() async {
      final name = normalizeCategoryName(draft.name);
      ensureCatalogSelection(iconKey: draft.iconKey, colorValue: draft.colorValue);
      await _ensureUnique(name, draft.kind, null);
      final rows = await _isar.categoryRecords.where().findAll();
      final nextOrder = rows.fold<int>(
        -1,
        (maxOrder, row) => row.sortOrder > maxOrder ? row.sortOrder : maxOrder,
      );
      final record = CategoryRecord()
        ..name = name
        ..kind = draft.kind
        ..colorValue = draft.colorValue
        ..iconKey = draft.iconKey
        ..isDefault = false
        ..sortOrder = nextOrder + 1;
      return _isar.categoryRecords.put(record);
    });
  }

  @override
  Future<void> update(Category category) {
    return _isar.writeTxn(() async {
      final existing = await _isar.categoryRecords.get(category.id);
      if (existing == null) {
        throw const InvalidCategoryException('Категория не найдена');
      }
      final name = normalizeCategoryName(category.name);
      ensureCatalogSelection(iconKey: category.iconKey, colorValue: category.colorValue);
      await _ensureUnique(name, existing.kind, existing.id);
      existing
        ..name = name
        ..colorValue = category.colorValue
        ..iconKey = category.iconKey;
      await _isar.categoryRecords.put(existing);
    });
  }

  @override
  Future<void> delete(int id) {
    return _isar.writeTxn(() async {
      final existing = await _isar.categoryRecords.get(id);
      if (existing == null) {
        throw const InvalidCategoryException('Категория не найдена');
      }
      if (existing.isDefault) {
        throw const InvalidCategoryException('Предустановленную категорию нельзя удалить');
      }
      final used = await _isar.transactionRecords.filter().categoryIdEqualTo(id).count();
      if (used > 0) {
        throw const InvalidCategoryException('Категория используется в операциях');
      }
      final rules = await _isar.recurringRuleRecords.filter().categoryIdEqualTo(id).count();
      if (rules > 0) {
        throw const InvalidCategoryException('Категория используется в повторяющихся операциях');
      }
      await _isar.budgetLimitRecords.filter().categoryIdEqualTo(id).deleteAll();
      await _isar.categoryRecords.delete(id);
    });
  }

  Future<void> _ensureUnique(String name, CashFlowType kind, int? exceptId) async {
    final rows = await _isar.categoryRecords.filter().kindEqualTo(kind).findAll();
    final duplicate = rows.any(
      (row) => row.id != exceptId && row.name.toLowerCase() == name.toLowerCase(),
    );
    if (duplicate) {
      throw const InvalidCategoryException('Категория с таким названием уже есть');
    }
  }
}
