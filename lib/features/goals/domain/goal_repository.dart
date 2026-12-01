import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';

abstract class GoalRepository {
  Stream<List<SavingsGoal>> watchAll();

  Future<SavingsGoal?> findById(int id);

  Future<int> add(GoalDraft draft);

  Future<void> update({
    required int id,
    required String name,
    required int targetKopecks,
    required DateTime? deadline,
  });

  Future<void> delete(int id);

  Stream<List<GoalContribution>> watchContributions(int goalId);

  Future<int> contribute(ContributionDraft draft);

  Future<void> deleteContribution(int id);
}
