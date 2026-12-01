import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/statistics/domain/month_comparison.dart';
import 'package:family_budget/shared/widgets/money_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('статистика показывает месяц, диаграмму и сравнение', (tester) async {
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

    await _add(tester, expense: true, amount: '1500', categoryKey: 'category-1');
    await _add(tester, expense: false, amount: '10000', categoryKey: 'category-3');

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-statistics')));
    await tester.pumpAndSettle();

    expect(_kopecks(tester, 'stat-income'), 1000000);
    expect(_kopecks(tester, 'stat-expense'), 150000);
    expect(_kopecks(tester, 'stat-balance'), 850000);
    expect(find.text(monthDeltaLabel(1000000)), findsOneWidget);
    expect(find.text(monthDeltaLabel(150000)), findsOneWidget);
    expect(find.text(monthDeltaLabel(850000)), findsOneWidget);
    expect(find.byKey(const Key('stat-chart')), findsOneWidget);
    expect(find.byKey(const ValueKey('stat-category-1')), findsOneWidget);

    await tester.tap(find.byKey(const Key('stat-incomes')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('stat-category-3')), findsOneWidget);
    expect(find.byKey(const ValueKey('stat-category-1')), findsNothing);

    await tester.tap(find.byKey(const Key('stat-expenses')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('previous-month')));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'stat-income'), 0);
    expect(_kopecks(tester, 'stat-expense'), 0);
    expect(_kopecks(tester, 'stat-balance'), 0);
    expect(find.text('Как в прошлом месяце'), findsNWidgets(3));
    expect(find.byKey(const Key('stat-chart-empty')), findsOneWidget);

    await tester.tap(find.byKey(const Key('current-month')));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'stat-balance'), 850000);
    expect(find.byKey(const ValueKey('stat-category-1')), findsOneWidget);
  }, timeout: const Timeout(Duration(minutes: 2)));
}

Future<void> _add(
  WidgetTester tester, {
  required bool expense,
  required String amount,
  required String categoryKey,
}) async {
  await tester.tap(find.byKey(Key(expense ? 'add-expense' : 'add-income')));
  await tester.pumpAndSettle();
  await tester.enterText(find.byKey(const Key('amount-field')), amount);
  await tester.tap(find.byKey(Key(categoryKey)));
  await tester.pump();
  await tester.ensureVisible(find.byKey(const Key('save-transaction')));
  await tester.tap(find.byKey(const Key('save-transaction')));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}

int _kopecks(WidgetTester tester, String key) {
  return tester.widget<MoneyText>(find.byKey(Key(key))).kopecks;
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
      id: 3,
      name: 'Зарплата',
      kind: CashFlowType.income,
      colorValue: 0xFF1B5E20,
      iconKey: 'salary',
      isDefault: true,
      sortOrder: 1,
    ),
  ];
}
