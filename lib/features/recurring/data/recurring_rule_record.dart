import 'package:isar_community/isar.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';

part 'recurring_rule_record.g.dart';

@collection
class RecurringRuleRecord {
  Id id = Isar.autoIncrement;

  @enumerated
  late CashFlowType type;

  late int amountKopecks;

  late int categoryId;

  String? comment;

  late int dayOfMonth;

  @enumerated
  late RecurringConfirmMode confirmMode;

  @Index()
  bool isActive = true;

  int? lastAppliedYear;

  int? lastAppliedMonth;

  late DateTime createdAt;
}
