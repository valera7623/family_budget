import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/goals/domain/goal_progress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('цель копится пополнениями и показывает прогресс', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final categories = _categories();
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
          settingsRepositoryProvider.overrideWithValue(FakeSettingsRepository()),
          reminderGatewayProvider.overrideWithValue(FakeReminderGateway()),
        ],
        child: const FamilyBudgetApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-goals')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('goals-empty')), findsOneWidget);

    await tester.tap(find.byKey(const Key('add-goal')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-goal')));
    await tester.pump();
    expect(find.text('Введите название'), findsOneWidget);
    expect(find.text('Укажите сумму больше нуля'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('goal-name-field')), 'Отпуск');
    await tester.enterText(find.byKey(const Key('goal-target-field')), '10000');
    await tester.tap(find.byKey(const Key('save-goal')));
    await _dismissMessages(tester);
    expect(_listStatus(tester), goalStatusText(savedKopecks: 0, targetKopecks: 1000000));

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('goal-home-1')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('goal-home-1')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('add-contribution')));
    await tester.pump();
    expect(find.text('Укажите сумму больше нуля'), findsOneWidget);

    await _contribute(tester, '2500');
    expect(_detailStatus(tester), goalStatusText(savedKopecks: 250000, targetKopecks: 1000000));

    await _contribute(tester, '8000');
    expect(_detailStatus(tester), goalStatusText(savedKopecks: 1050000, targetKopecks: 1000000));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('goal-home-1')), findsNothing);

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    if (find.byKey(const Key('open-goals')).evaluate().isNotEmpty) {
      await tester.tap(find.byKey(const Key('open-goals')));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byKey(const ValueKey('goal-row-1')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('delete-contribution-2')));
    await tester.tap(find.byKey(const Key('delete-contribution-2')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await _dismissMessages(tester);
    expect(_detailStatus(tester), goalStatusText(savedKopecks: 250000, targetKopecks: 1000000));

    await tester.tap(find.byKey(const Key('edit-goal')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('goal-name-field')), 'Море');
    await tester.tap(find.byKey(const Key('save-goal')));
    await _dismissMessages(tester);
    expect(find.text('Море'), findsWidgets);

    await tester.tap(find.byKey(const Key('delete-goal')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await _dismissMessages(tester);
    expect(find.byKey(const Key('goals-empty')), findsOneWidget);
    expect(find.text('Море'), findsNothing);
  }, timeout: const Timeout(Duration(minutes: 2)));
}

Future<void> _contribute(WidgetTester tester, String amount) async {
  await tester.enterText(find.byKey(const Key('contribution-amount-field')), amount);
  await tester.ensureVisible(find.byKey(const Key('add-contribution')));
  await tester.tap(find.byKey(const Key('add-contribution')));
  await _dismissMessages(tester);
}

String _listStatus(WidgetTester tester) {
  return tester.widget<Text>(find.byKey(const Key('goal-status-1'))).data!;
}

String _detailStatus(WidgetTester tester) {
  return tester.widget<Text>(find.byKey(const Key('goal-detail-status'))).data!;
}

Future<void> _dismissMessages(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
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
