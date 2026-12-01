import 'package:isar_community/isar.dart';

import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/features/goals/data/goal_contribution_record.dart';
import 'package:family_budget/features/goals/data/goal_mapper.dart';
import 'package:family_budget/features/goals/data/goal_record.dart';
import 'package:family_budget/features/goals/domain/goal_contribution.dart';
import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/domain/goal_repository.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';

class IsarGoalRepository implements GoalRepository {
  IsarGoalRepository(this._isar);

  final Isar _isar;

  @override
  Stream<List<SavingsGoal>> watchAll() {
    return _isar.goalRecords.where().watch(fireImmediately: true).map((rows) {
      final goals = [for (final row in rows) toSavingsGoal(row)]..sort(compareGoals);
      return goals;
    });
  }

  @override
  Future<SavingsGoal?> findById(int id) async {
    final row = await _isar.goalRecords.get(id);
    if (row == null) return null;
    return toSavingsGoal(row);
  }

  @override
  Future<int> add(GoalDraft draft) {
    return _isar.writeTxn(() async {
      final name = normalizeGoalName(draft.name);
      ensureValidTarget(draft.targetKopecks);
      final record = GoalRecord()
        ..name = name
        ..targetKopecks = draft.targetKopecks
        ..savedKopecks = 0
        ..deadline = _dateOnly(draft.deadline)
        ..createdAt = DateTime.now();
      return _isar.goalRecords.put(record);
    });
  }

  @override
  Future<void> update({
    required int id,
    required String name,
    required int targetKopecks,
    required DateTime? deadline,
  }) {
    return _isar.writeTxn(() async {
      final existing = await _isar.goalRecords.get(id);
      if (existing == null) {
        throw const InvalidGoalException('Цель не найдена');
      }
      final nameValue = normalizeGoalName(name);
      ensureValidTarget(targetKopecks);
      existing
        ..name = nameValue
        ..targetKopecks = targetKopecks
        ..deadline = _dateOnly(deadline);
      await _isar.goalRecords.put(existing);
    });
  }

  @override
  Future<void> delete(int id) {
    return _isar.writeTxn(() async {
      final existing = await _isar.goalRecords.get(id);
      if (existing == null) {
        throw const InvalidGoalException('Цель не найдена');
      }
      await _isar.goalContributionRecords.filter().goalIdEqualTo(id).deleteAll();
      await _isar.goalRecords.delete(id);
    });
  }

  @override
  Stream<List<GoalContribution>> watchContributions(int goalId) {
    return _isar.goalContributionRecords.filter().goalIdEqualTo(goalId).watch(fireImmediately: true).map((
      rows,
    ) {
      final items = [for (final row in rows) toGoalContribution(row)]..sort(_newestFirst);
      return items;
    });
  }

  @override
  Future<int> contribute(ContributionDraft draft) {
    return _isar.writeTxn(() async {
      final goal = await _isar.goalRecords.get(draft.goalId);
      if (goal == null) {
        throw const InvalidGoalException('Цель не найдена');
      }
      ensureValidContribution(draft.amountKopecks);
      final now = DateTime.now();
      final record = GoalContributionRecord()
        ..goalId = draft.goalId
        ..amountKopecks = draft.amountKopecks
        ..dateKey = dateKeyOf(draft.date)
        ..comment = normalizeGoalComment(draft.comment)
        ..createdAt = now;
      final id = await _isar.goalContributionRecords.put(record);
      goal.savedKopecks += draft.amountKopecks;
      await _isar.goalRecords.put(goal);
      return id;
    });
  }

  @override
  Future<void> deleteContribution(int id) {
    return _isar.writeTxn(() async {
      final existing = await _isar.goalContributionRecords.get(id);
      if (existing == null) {
        throw const InvalidGoalException('Пополнение не найдено');
      }
      final goal = await _isar.goalRecords.get(existing.goalId);
      if (goal != null) {
        final next = goal.savedKopecks - existing.amountKopecks;
        goal.savedKopecks = next < 0 ? 0 : next;
        await _isar.goalRecords.put(goal);
      }
      await _isar.goalContributionRecords.delete(id);
    });
  }
}

DateTime? _dateOnly(DateTime? value) {
  if (value == null) return null;
  return DateTime(value.year, value.month, value.day);
}

int _newestFirst(GoalContribution a, GoalContribution b) {
  final byDate = b.date.compareTo(a.date);
  if (byDate != 0) return byDate;
  return b.id.compareTo(a.id);
}
