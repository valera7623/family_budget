import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 11, 30);

  test('срок без даты и достигнутая цель ничего не отмечают', () {
    expect(goalDeadlinePassed(_sample(deadline: null, saved: 100, target: 1000), today), isFalse);
    expect(
      goalDeadlinePassed(_sample(deadline: DateTime(2026, 11, 1), saved: 1000, target: 1000), today),
      isFalse,
    );
    expect(goalDeadlinePassed(_sample(deadline: today, saved: 100, target: 1000), today), isFalse);
  });

  test('прошедший срок у открытой цели отмечается', () {
    expect(
      goalDeadlinePassed(_sample(deadline: DateTime(2026, 11, 29), saved: 100, target: 1000), today),
      isTrue,
    );
  });
}

SavingsGoal _sample({required DateTime? deadline, required int saved, required int target}) {
  return SavingsGoal(
    id: 1,
    name: 'Отпуск',
    targetKopecks: target,
    savedKopecks: saved,
    deadline: deadline,
    createdAt: DateTime(2026, 1, 1),
  );
}
