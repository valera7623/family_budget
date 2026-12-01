import 'package:family_budget/features/recurring/data/recurring_rule_record.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';

RecurringRule toRecurringRule(RecurringRuleRecord row) {
  return RecurringRule(
    id: row.id,
    type: row.type,
    amountKopecks: row.amountKopecks,
    categoryId: row.categoryId,
    comment: row.comment,
    dayOfMonth: row.dayOfMonth,
    confirmMode: row.confirmMode,
    isActive: row.isActive,
    lastAppliedYear: row.lastAppliedYear,
    lastAppliedMonth: row.lastAppliedMonth,
  );
}
