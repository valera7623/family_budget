import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_schedule.dart';
import 'package:family_budget/features/recurring/domain/recurring_scheduler.dart';

final recurringRulesProvider = StreamProvider<List<RecurringRule>>((ref) {
  return ref.watch(recurringRepositoryProvider).watchAll().map((rules) {
    final sorted = [...rules]..sort(compareRecurringRules);
    return sorted;
  });
});

final recurringSchedulerProvider = Provider<RecurringScheduler>((ref) {
  return RecurringScheduler(
    rules: ref.watch(recurringRepositoryProvider),
    transactions: ref.watch(transactionRepositoryProvider),
  );
});

final recurringSyncProvider = FutureProvider<int>((ref) {
  return ref.watch(recurringSchedulerProvider).applyDueAutomatic(DateTime.now());
});
