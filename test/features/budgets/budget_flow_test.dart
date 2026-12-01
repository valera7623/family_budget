import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/budgets/domain/budget_progress.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('лимит показывает прогресс и предупреждает с 80%', (tester) async {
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
    await tester.tap(find.byKey(const Key('open-limits')));
    await tester.pumpAndSettle();
    expect(_status(tester), 'Лимит не задан');
    expect(find.text('Зарплата'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('limit-row-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-limit')));
    await tester.pump();
    expect(find.text('Укажите сумму больше нуля'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('limit-amount-field')), '1000');
    await tester.tap(find.byKey(const Key('save-limit')));
    await _dismissMessages(tester);
    expect(_status(tester), budgetStatusText(spentKopecks: 0, limitKopecks: 100000));

    await tester.tap(find.byKey(const Key('previous-month')));
    await tester.pumpAndSettle();
    expect(_status(tester), 'Лимит не задан');
    await tester.tap(find.byKey(const Key('current-month')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-expense')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('amount-field')), '900');
    await tester.tap(find.byKey(const Key('category-1')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('save-transaction')));
    await tester.tap(find.byKey(const Key('save-transaction')));
    await _dismissMessages(tester);

    expect(find.byKey(const ValueKey('limit-warning-1')), findsOneWidget);
    expect(find.textContaining('Близко к лимиту'), findsOneWidget);

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    expect(_status(tester), budgetStatusText(spentKopecks: 90000, limitKopecks: 100000));

    await tester.tap(find.byKey(const ValueKey('limit-row-1')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('limit-amount-field')), '500');
    await tester.ensureVisible(find.byKey(const Key('save-limit')));
    await tester.tap(find.byKey(const Key('save-limit')));
    await _dismissMessages(tester);
    expect(_status(tester), budgetStatusText(spentKopecks: 90000, limitKopecks: 50000));

    await tester.tap(find.byKey(const ValueKey('limit-row-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('delete-limit')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await _dismissMessages(tester);
    expect(_status(tester), 'Лимит не задан');
  }, timeout: const Timeout(Duration(minutes: 2)));
}

String _status(WidgetTester tester) {
  return tester.widget<Text>(find.byKey(const Key('limit-status-1'))).data!;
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
    Category(
      id: 2,
      name: 'Транспорт',
      kind: CashFlowType.expense,
      colorValue: 0xFF1565C0,
      iconKey: 'bus',
      isDefault: true,
      sortOrder: 1,
    ),
    Category(
      id: 3,
      name: 'Зарплата',
      kind: CashFlowType.income,
      colorValue: 0xFF1B5E20,
      iconKey: 'salary',
      isDefault: true,
      sortOrder: 2,
    ),
  ];
}
