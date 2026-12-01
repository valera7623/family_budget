import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:family_budget/features/goals/domain/savings_goal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('прогресс цели: остаток, достижение и превышение', () {
    expect(goalStatus(savedKopecks: 0, targetKopecks: 100000), GoalStatus.active);
    expect(goalStatus(savedKopecks: 100000, targetKopecks: 100000), GoalStatus.reached);
    expect(goalStatus(savedKopecks: 100001, targetKopecks: 100000), GoalStatus.over);
    expect(goalPercent(savedKopecks: 25000, targetKopecks: 100000), 25);
    expect(goalProgressValue(savedKopecks: 150000, targetKopecks: 100000), 1);
    expect(
      goalStatusText(savedKopecks: 750000, targetKopecks: 1000000),
      'Осталось 2\u00A0500,00\u00A0₽',
    );
    expect(goalStatusText(savedKopecks: 1000000, targetKopecks: 1000000), 'Цель достигнута');
    expect(
      goalStatusText(savedKopecks: 1050000, targetKopecks: 1000000),
      'Сверх цели на 500,00\u00A0₽',
    );
    expect(isGoalOpen(_goal(saved: 99999)), isTrue);
    expect(isGoalOpen(_goal(saved: 100000)), isFalse);
  });
}

SavingsGoal _goal({required int saved}) {
  return SavingsGoal(
    id: 1,
    name: 'Отпуск',
    targetKopecks: 100000,
    savedKopecks: saved,
    deadline: null,
    createdAt: DateTime(2026, 11, 30),
  );
}
