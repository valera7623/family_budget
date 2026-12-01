import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/features/goals/data/goal_contribution_record.dart';
import 'package:family_budget/features/goals/data/goal_record.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';

SavingsGoal toSavingsGoal(GoalRecord row) {
  return SavingsGoal(
    id: row.id,
    name: row.name,
    targetKopecks: row.targetKopecks,
    savedKopecks: row.savedKopecks,
    deadline: row.deadline,
    createdAt: row.createdAt,
  );
}

GoalContribution toGoalContribution(GoalContributionRecord row) {
  return GoalContribution(
    id: row.id,
    goalId: row.goalId,
    amountKopecks: row.amountKopecks,
    date: dateFromKey(row.dateKey),
    comment: row.comment,
  );
}
