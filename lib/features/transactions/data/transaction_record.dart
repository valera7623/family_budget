import 'package:isar_community/isar.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';

part 'transaction_record.g.dart';

@collection
class TransactionRecord {
  Id id = Isar.autoIncrement;

  @enumerated
  late CashFlowType type;

  late int amountKopecks;

  @Index()
  late int dateKey;

  @Index()
  late int categoryId;

  String? comment;

  String? receiptPhotoPath;

  late DateTime createdAt;

  late DateTime updatedAt;
}
