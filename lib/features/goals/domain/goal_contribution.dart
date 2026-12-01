class GoalContribution {
  const GoalContribution({
    required this.id,
    required this.goalId,
    required this.amountKopecks,
    required this.date,
    required this.comment,
  });

  final int id;
  final int goalId;
  final int amountKopecks;
  final DateTime date;
  final String? comment;
}
