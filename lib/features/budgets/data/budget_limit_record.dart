import 'package:isar_community/isar.dart';

part 'budget_limit_record.g.dart';

@collection
class BudgetLimitRecord {
  Id id = Isar.autoIncrement;

  @Index(composite: [CompositeIndex('year'), CompositeIndex('month')], unique: true)
  late int categoryId;

  late int year;

  late int month;

  late int limitKopecks;
}
