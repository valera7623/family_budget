import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';

enum GoalStatus { active, reached, over }

GoalStatus goalStatus({required int savedKopecks, required int targetKopecks}) {
  if (savedKopecks > targetKopecks) return GoalStatus.over;
  if (savedKopecks == targetKopecks) return GoalStatus.reached;
  return GoalStatus.active;
}

String goalStatusText({required int savedKopecks, required int targetKopecks}) {
  switch (goalStatus(savedKopecks: savedKopecks, targetKopecks: targetKopecks)) {
    case GoalStatus.active:
      return 'Осталось ${formatKopecks(targetKopecks - savedKopecks)}';
    case GoalStatus.reached:
      return 'Цель достигнута';
    case GoalStatus.over:
      return 'Сверх цели на ${formatKopecks(savedKopecks - targetKopecks)}';
  }
}

int goalPercent({required int savedKopecks, required int targetKopecks}) {
  if (targetKopecks <= 0) return 0;
  return (savedKopecks * 100) ~/ targetKopecks;
}

double goalProgressValue({required int savedKopecks, required int targetKopecks}) {
  if (targetKopecks <= 0 || savedKopecks <= 0) return 0;
  final value = savedKopecks / targetKopecks;
  if (value > 1) return 1;
  return value;
}

bool isGoalOpen(SavingsGoal goal) => goal.savedKopecks < goal.targetKopecks;

/// Срок прошёл, а накоплено меньше цели. День срока ещё считается текущим.
bool goalDeadlinePassed(SavingsGoal goal, DateTime today) {
  final deadline = goal.deadline;
  if (deadline == null || !isGoalOpen(goal)) return false;
  final due = DateTime(deadline.year, deadline.month, deadline.day);
  final day = DateTime(today.year, today.month, today.day);
  return day.isAfter(due);
}

int compareGoals(SavingsGoal a, SavingsGoal b) {
  final byDate = a.createdAt.compareTo(b.createdAt);
  if (byDate != 0) return byDate;
  return a.id.compareTo(b.id);
}
