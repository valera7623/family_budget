import 'package:family_budget/features/recurring/domain/recurring_reminder.dart';

abstract class ReminderGateway {
  Future<void> sync(List<PlannedReminder> reminders);
}
