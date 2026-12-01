import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/recurring/domain/recurring_reminder.dart';
import 'package:family_budget/features/settings/domain/backup_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('напоминание ставится на правило и снимается в настройках', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final categories = _categories();
    final gateway = FakeReminderGateway();
    final settings = FakeSettingsRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          transactionRepositoryProvider.overrideWithValue(
            FakeTransactionRepository(categories: categories),
          ),
          categoryRepositoryProvider.overrideWithValue(FakeCategoryRepository(categories)),
          budgetRepositoryProvider.overrideWithValue(FakeBudgetRepository(categories: categories)),
          recurringRepositoryProvider.overrideWithValue(
            FakeRecurringRepository(categories: categories),
          ),
          goalRepositoryProvider.overrideWithValue(FakeGoalRepository()),
          settingsRepositoryProvider.overrideWithValue(settings),
          reminderGatewayProvider.overrideWithValue(gateway),
          backupStoreProvider.overrideWithValue(_EmptyBackups()),
        ],
        child: const FamilyBudgetApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(gateway.scheduled, isEmpty);

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-recurring')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-recurring')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('recurring-name-field')), 'Кружок');
    await tester.enterText(find.byKey(const Key('recurring-amount-field')), '500');
    await tester.enterText(find.byKey(const Key('recurring-day-field')), '15');
    await tester.ensureVisible(find.byKey(const Key('category-1')));
    await tester.tap(find.byKey(const Key('category-1')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('save-recurring')));
    await tester.tap(find.byKey(const Key('save-recurring')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    expect(gateway.scheduled, hasLength(1));
    expect(gateway.scheduled.single.title, 'Пора внести');
    expect(gateway.scheduled.single.body, contains('Кружок'));
    expect(gateway.scheduled.single.when.hour, reminderHour);
    expect(gateway.scheduled.single.when.isAfter(DateTime.now()), isTrue);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('reminders-enabled')));
    await tester.pumpAndSettle();
    expect(settings.remindersEnabled, isFalse);
    expect(gateway.scheduled, isEmpty);

    await tester.tap(find.byKey(const Key('reminders-enabled')));
    await tester.pumpAndSettle();
    expect(gateway.scheduled, hasLength(1));
  }, timeout: const Timeout(Duration(minutes: 2)));
}

List<Category> _categories() {
  return const [
    Category(
      id: 1,
      name: 'Продукты',
      kind: CashFlowType.expense,
      colorValue: 0xFF2E7D32,
      iconKey: 'shopping_basket',
      isDefault: true,
      sortOrder: 0,
    ),
  ];
}

class _EmptyBackups implements BackupStore {
  @override
  Future<void> delete(String name) async {}

  @override
  Future<List<BackupFile>> list() async => const [];

  @override
  Future<String> read(String name) async => '';

  @override
  Future<BackupFile> save(String json, {DateTime? now}) async {
    return BackupFile(name: 'backup-1.json', createdAt: DateTime(2026));
  }
}
