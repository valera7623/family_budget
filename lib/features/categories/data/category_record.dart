import 'package:isar_community/isar.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';

part 'category_record.g.dart';

@collection
class CategoryRecord {
  Id id = Isar.autoIncrement;

  late String name;

  @enumerated
  @Index()
  late CashFlowType kind;

  late int colorValue;

  late String iconKey;

  late bool isDefault;

  @Index()
  late int sortOrder;
}
