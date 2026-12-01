import 'package:isar_community/isar.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/category_mapper.dart';
import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/recurring/data/recurring_mapper.dart';
import 'package:family_budget/features/recurring/data/recurring_rule_record.dart';
import 'package:family_budget/features/recurring/domain/recurring_repository.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';

class IsarRecurringRepository implements RecurringRepository {
  IsarRecurringRepository(this._isar);

  final Isar _isar;

  @override
  Stream<List<RecurringRule>> watchAll() {
    return _isar.recurringRuleRecords.where().watch(fireImmediately: true).map((rows) {
      final rules = [for (final row in rows) toRecurringRule(row)]..sort(compareRecurringRules);
      return rules;
    });
  }

  @override
  Future<List<RecurringRule>> loadAll() async {
    final rows = await _isar.recurringRuleRecords.where().findAll();
    final rules = [for (final row in rows) toRecurringRule(row)]..sort(compareRecurringRules);
    return rules;
  }

  @override
  Future<RecurringRule?> findById(int id) async {
    final row = await _isar.recurringRuleRecords.get(id);
    if (row == null) return null;
    return toRecurringRule(row);
  }

  @override
  Future<int> add(RecurringDraft draft) {
    return _isar.writeTxn(() async {
      final name = normalizeRecurringName(draft.name);
      await _validate(draft.categoryId, draft.type, draft.amountKopecks, draft.dayOfMonth);
      final record = RecurringRuleRecord()
        ..type = draft.type
        ..amountKopecks = draft.amountKopecks
        ..categoryId = draft.categoryId
        ..comment = name
        ..dayOfMonth = draft.dayOfMonth
        ..confirmMode = draft.confirmMode
        ..isActive = draft.isActive
        ..createdAt = DateTime.now();
      return _isar.recurringRuleRecords.put(record);
    });
  }

  @override
  Future<void> update(RecurringRule rule) {
    return _isar.writeTxn(() async {
      final existing = await _isar.recurringRuleRecords.get(rule.id);
      if (existing == null) {
        throw const InvalidRecurringException('Правило не найдено');
      }
      final name = normalizeRecurringName(rule.comment ?? '');
      await _validate(rule.categoryId, rule.type, rule.amountKopecks, rule.dayOfMonth);
      existing
        ..type = rule.type
        ..amountKopecks = rule.amountKopecks
        ..categoryId = rule.categoryId
        ..comment = name
        ..dayOfMonth = rule.dayOfMonth
        ..confirmMode = rule.confirmMode
        ..isActive = rule.isActive;
      await _isar.recurringRuleRecords.put(existing);
    });
  }

  @override
  Future<void> delete(int id) {
    return _isar.writeTxn(() async {
      final existing = await _isar.recurringRuleRecords.get(id);
      if (existing == null) {
        throw const InvalidRecurringException('Правило не найдено');
      }
      await _isar.recurringRuleRecords.delete(id);
    });
  }

  @override
  Future<void> markApplied(int id, int year, int month) {
    return _isar.writeTxn(() async {
      final existing = await _isar.recurringRuleRecords.get(id);
      if (existing == null) {
        throw const InvalidRecurringException('Правило не найдено');
      }
      existing
        ..lastAppliedYear = year
        ..lastAppliedMonth = month;
      await _isar.recurringRuleRecords.put(existing);
    });
  }

  Future<void> _validate(
    int categoryId,
    CashFlowType type,
    int amountKopecks,
    int dayOfMonth,
  ) async {
    final row = await _isar.categoryRecords.get(categoryId);
    ensureValidRecurring(
      amountKopecks: amountKopecks,
      dayOfMonth: dayOfMonth,
      category: row == null ? null : toCategory(row),
      type: type,
    );
  }
}
