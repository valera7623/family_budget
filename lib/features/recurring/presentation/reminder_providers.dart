import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/recurring/domain/recurring_reminder.dart';
import 'package:family_budget/features/recurring/presentation/recurring_providers.dart';
import 'package:family_budget/features/settings/presentation/settings_providers.dart';

final reminderSyncProvider = FutureProvider<void>((ref) async {
  final rules = ref.watch(recurringRulesProvider);
  final enabled = ref.watch(remindersEnabledProvider);
  if (!rules.hasValue || !enabled.hasValue) return;
  final plan = enabled.requireValue
      ? plannedReminders(rules.requireValue, DateTime.now())
      : const <PlannedReminder>[];
  await ref.read(reminderGatewayProvider).sync(plan);
});
