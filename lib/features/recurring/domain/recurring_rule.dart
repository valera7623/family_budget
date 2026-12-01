import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';

class RecurringRule {
  const RecurringRule({
    required this.id,
    required this.type,
    required this.amountKopecks,
    required this.categoryId,
    required this.comment,
    required this.dayOfMonth,
    required this.confirmMode,
    required this.isActive,
    required this.lastAppliedYear,
    required this.lastAppliedMonth,
  });

  final int id;
  final CashFlowType type;
  final int amountKopecks;
  final int categoryId;
  final String? comment;
  final int dayOfMonth;
  final RecurringConfirmMode confirmMode;
  final bool isActive;
  final int? lastAppliedYear;
  final int? lastAppliedMonth;
}
