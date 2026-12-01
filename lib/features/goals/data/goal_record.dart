import 'package:isar_community/isar.dart';

part 'goal_record.g.dart';

@collection
class GoalRecord {
  Id id = Isar.autoIncrement;

  late String name;

  late int targetKopecks;

  int savedKopecks = 0;

  DateTime? deadline;

  late DateTime createdAt;
}
