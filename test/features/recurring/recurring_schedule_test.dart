import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('день 31 в феврале сдвигается на последний день месяца', () {
    expect(recurringDate(2026, 2, 31), DateTime(2026, 2, 28));
    expect(recurringDate(2024, 2, 31), DateTime(2024, 2, 29));
    expect(recurringDate(2026, 11, 5), DateTime(2026, 11, 5));
  });

  test('правило ждёт наступления дня и не повторяется в том же месяце', () {
    final rule = _rule(day: 15);
    expect(isRecurringDue(rule, DateTime(2026, 11, 14)), isFalse);
    expect(isRecurringDue(rule, DateTime(2026, 11, 15, 23)), isTrue);

    final applied = _rule(day: 15, year: 2026, month: 11);
    expect(isRecurringDue(applied, DateTime(2026, 11, 30)), isFalse);
    expect(isRecurringDue(applied, DateTime(2026, 12, 15)), isTrue);
    expect(isRecurringDue(_rule(day: 1, active: false), DateTime(2026, 11, 30)), isFalse);
  });

  test('ручное правило попадает в подтверждение, автоматическое — нет', () {
    final manual = _rule(day: 1);
    final automatic = _rule(day: 1, mode: RecurringConfirmMode.automatic, id: 2);
    final pending = pendingRecurring([automatic, manual], DateTime(2026, 11, 30));
    expect(pending.map((rule) => rule.id), [1]);
  });
}

RecurringRule _rule({
  int id = 1,
  int day = 1,
  bool active = true,
  int? year,
  int? month,
  RecurringConfirmMode mode = RecurringConfirmMode.manual,
}) {
  return RecurringRule(
    id: id,
    type: CashFlowType.expense,
    amountKopecks: 100000,
    categoryId: 1,
    comment: 'ЖКХ',
    dayOfMonth: day,
    confirmMode: mode,
    isActive: active,
    lastAppliedYear: year,
    lastAppliedMonth: month,
  );
}
