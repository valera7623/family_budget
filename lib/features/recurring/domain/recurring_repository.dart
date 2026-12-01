import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';

abstract class RecurringRepository {
  Stream<List<RecurringRule>> watchAll();

  Future<List<RecurringRule>> loadAll();

  Future<RecurringRule?> findById(int id);

  Future<int> add(RecurringDraft draft);

  Future<void> update(RecurringRule rule);

  Future<void> delete(int id);

  Future<void> markApplied(int id, int year, int month);
}
