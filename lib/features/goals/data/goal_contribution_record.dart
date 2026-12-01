import 'package:isar_community/isar.dart';

part 'goal_contribution_record.g.dart';

@collection
class GoalContributionRecord {
  Id id = Isar.autoIncrement;

  @Index()
  late int goalId;

  late int amountKopecks;

  @Index()
  late int dateKey;

  String? comment;

  late DateTime createdAt;
}
