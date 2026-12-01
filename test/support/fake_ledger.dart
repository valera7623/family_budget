import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';

import 'fake_repositories.dart';

class FakeLedgerRepository implements LedgerRepository {
  FakeLedgerRepository({
    required this.categories,
    required this.transactions,
    required this.budgets,
    required this.recurring,
    required this.goals,
    required this.settings,
  });

  final FakeCategoryRepository categories;
  final FakeTransactionRepository transactions;
  final FakeBudgetRepository budgets;
  final FakeRecurringRepository recurring;
  final FakeGoalRepository goals;
  final FakeSettingsRepository settings;

  @override
  Future<LedgerSnapshot> load() async {
    return LedgerSnapshot(
      theme: settings.current,
      remindersEnabled: settings.remindersEnabled,
      categories: categories.stored(),
      transactions: transactions.stored(),
      budgets: budgets.stored(),
      recurring: recurring.stored(),
      goals: goals.storedGoals(),
      contributions: goals.storedContributions(),
    );
  }

  @override
  Future<void> replace(LedgerSnapshot snapshot) async {
    categories.replaceStored(snapshot.categories);
    transactions.replaceStored(snapshot.transactions);
    budgets.replaceStored(snapshot.budgets);
    recurring.replaceStored(snapshot.recurring);
    goals.replaceStored(snapshot.goals, snapshot.contributions);
    await settings.setTheme(snapshot.theme);
    await settings.setReminders(snapshot.remindersEnabled);
  }
}
