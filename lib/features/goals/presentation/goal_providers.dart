import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';

final goalsProvider = StreamProvider<List<SavingsGoal>>((ref) {
  return ref.watch(goalRepositoryProvider).watchAll().map((goals) {
    final sorted = [...goals]..sort(compareGoals);
    return sorted;
  });
});

final goalContributionsProvider = StreamProvider.family<List<GoalContribution>, int>((ref, goalId) {
  return ref.watch(goalRepositoryProvider).watchContributions(goalId);
});
