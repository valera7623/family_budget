import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';

DateTime recurringDate(int year, int month, int dayOfMonth) {
  final lastDay = DateTime(year, month + 1, 0).day;
  final day = dayOfMonth > lastDay ? lastDay : dayOfMonth;
  return DateTime(year, month, day);
}

bool isAppliedInMonth(RecurringRule rule, DateTime day) {
  return rule.lastAppliedYear == day.year && rule.lastAppliedMonth == day.month;
}

bool isRecurringDue(RecurringRule rule, DateTime day) {
  final today = dateOnly(day);
  if (!rule.isActive || isAppliedInMonth(rule, today)) return false;
  final scheduled = recurringDate(today.year, today.month, rule.dayOfMonth);
  return !scheduled.isAfter(today);
}

String recurringTitle(RecurringRule rule) {
  final name = rule.comment?.trim();
  if (name == null || name.isEmpty) return 'Без названия';
  return name;
}

String recurringSubtitle(RecurringRule rule) {
  final mode = rule.confirmMode == RecurringConfirmMode.automatic ? 'автоматически' : 'вручную';
  final schedule = 'Каждый месяц, ${rule.dayOfMonth}-го';
  if (!rule.isActive) return '$schedule · выключено';
  return '$schedule · $mode';
}

List<RecurringRule> pendingRecurring(List<RecurringRule> rules, DateTime day) {
  final pending = [
    for (final rule in rules)
      if (rule.confirmMode == RecurringConfirmMode.manual && isRecurringDue(rule, day)) rule,
  ]..sort((a, b) {
    final byDay = a.dayOfMonth.compareTo(b.dayOfMonth);
    if (byDay != 0) return byDay;
    return a.id.compareTo(b.id);
  });
  return pending;
}

int compareRecurringRules(RecurringRule a, RecurringRule b) {
  if (a.isActive != b.isActive) return a.isActive ? -1 : 1;
  final byDay = a.dayOfMonth.compareTo(b.dayOfMonth);
  if (byDay != 0) return byDay;
  return a.id.compareTo(b.id);
}
