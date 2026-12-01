import 'package:family_budget/core/money/money.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';

const reminderHour = 9;

class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.title,
    required this.body,
    required this.when,
  });

  final int id;
  final String title;
  final String body;
  final DateTime when;
}

List<PlannedReminder> plannedReminders(List<RecurringRule> rules, DateTime now) {
  final reminders = [
    for (final rule in rules)
      if (rule.isActive)
        PlannedReminder(
          id: rule.id,
          title: reminderTitle(rule),
          body: reminderBody(rule),
          when: nextReminderAt(rule, now),
        ),
  ]..sort((a, b) => a.id.compareTo(b.id));
  return reminders;
}

DateTime nextReminderAt(RecurringRule rule, DateTime now) {
  final start = DateTime(now.year, now.month);
  for (var offset = 0; offset < 24; offset++) {
    final month = DateTime(start.year, start.month + offset);
    final day = recurringDate(month.year, month.month, rule.dayOfMonth);
    if (isAppliedInMonth(rule, day)) continue;
    final when = DateTime(day.year, day.month, day.day, reminderHour);
    if (when.isAfter(now)) return when;
  }
  final day = recurringDate(start.year + 2, start.month, rule.dayOfMonth);
  return DateTime(day.year, day.month, day.day, reminderHour);
}

String reminderTitle(RecurringRule rule) {
  return rule.confirmMode == RecurringConfirmMode.manual ? 'Пора внести' : 'Повторяющаяся операция';
}

String reminderBody(RecurringRule rule) {
  final amount = formatKopecks(rule.amountKopecks);
  final name = recurringTitle(rule);
  if (rule.confirmMode == RecurringConfirmMode.manual) {
    return '$name · $amount. Нужно подтвердить';
  }
  return '$name · $amount появится в учёте';
}
