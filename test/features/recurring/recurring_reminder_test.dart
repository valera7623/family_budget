import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_reminder.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ставит напоминание на ближайшие 9:00 и пропускает выключенное', () {
    final manual = _rule(id: 1, day: 15);
    final automatic = _rule(
      id: 2,
      day: 31,
      mode: RecurringConfirmMode.automatic,
      name: 'Зарплата',
      type: CashFlowType.income,
    );
    final inactive = _rule(id: 3, day: 10, active: false);
    final applied = _rule(id: 4, day: 20, lastYear: 2026, lastMonth: 11);

    final reminders = plannedReminders(
      [inactive, applied, automatic, manual],
      DateTime(2026, 11, 10, 8),
    );

    expect(reminders.map((item) => item.id), [1, 2, 4]);
    expect(reminders[0].when, DateTime(2026, 11, 15, 9));
    expect(reminders[0].title, 'Пора внести');
    expect(reminders[0].body, 'Кружок · 500,00\u00A0₽. Нужно подтвердить');
    expect(reminders[1].when, DateTime(2026, 11, 30, 9));
    expect(reminders[1].title, 'Повторяющаяся операция');
    expect(reminders[1].body, contains('появится в учёте'));
    expect(reminders[2].when, DateTime(2026, 12, 20, 9));
  });

  test('после 9:00 переносит напоминание на следующий месяц', () {
    final rule = _rule(id: 1, day: 15);
    expect(nextReminderAt(rule, DateTime(2026, 11, 15, 9)), DateTime(2026, 12, 15, 9));
    expect(nextReminderAt(_rule(id: 1, day: 31), DateTime(2024, 2, 1, 8)), DateTime(2024, 2, 29, 9));
    expect(nextReminderAt(_rule(id: 1, day: 31), DateTime(2026, 2, 1, 8)), DateTime(2026, 2, 28, 9));
  });
}

RecurringRule _rule({
  required int id,
  required int day,
  CashFlowType type = CashFlowType.expense,
  RecurringConfirmMode mode = RecurringConfirmMode.manual,
  String name = 'Кружок',
  bool active = true,
  int? lastYear,
  int? lastMonth,
}) {
  return RecurringRule(
    id: id,
    type: type,
    amountKopecks: 50000,
    categoryId: 1,
    comment: name,
    dayOfMonth: day,
    confirmMode: mode,
    isActive: active,
    lastAppliedYear: lastYear,
    lastAppliedMonth: lastMonth,
  );
}

