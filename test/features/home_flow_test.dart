import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/shared/widgets/money_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_repositories.dart';

void main() {
  testWidgets('сводка, список, правка и удаление операций', (tester) async {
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

    expect(_kopecks(tester, 'balance'), 0);
    expect(find.byKey(const Key('home-empty')), findsOneWidget);

    await tester.tap(find.byKey(const Key('add-expense')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-transaction')));
    await tester.pump();
    expect(find.text('Укажите сумму больше нуля'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('amount-field')), '1500');
    await tester.tap(find.byKey(const Key('category-1')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('save-transaction')));
    await tester.tap(find.byKey(const Key('save-transaction')));
    await _dismissMessages(tester);

    expect(_kopecks(tester, 'balance'), -150000);
    expect(_kopecks(tester, 'expense-total'), 150000);
    expect(_kopecks(tester, 'income-total'), 0);
    expect(find.byKey(const ValueKey('transaction-1')), findsOneWidget);

    await tester.tap(find.text('Операции'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('transaction-1')), findsOneWidget);

    await tester.tap(find.byKey(const Key('previous-month')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('transaction-1')), findsNothing);
    expect(find.byKey(const Key('list-empty')), findsOneWidget);

    await tester.tap(find.byKey(const Key('current-month')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Доходы'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('transaction-1')), findsNothing);

    await tester.tap(find.text('Расходы'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('transaction-1')), findsOneWidget);

    await tester.tap(find.byKey(const Key('add-transaction')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sheet-income')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('amount-field')), '10000');
    await tester.tap(find.byKey(const Key('category-3')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('save-transaction')));
    await tester.tap(find.byKey(const Key('save-transaction')));
    await _dismissMessages(tester);

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'income-total'), 1000000);
    expect(_kopecks(tester, 'expense-total'), 150000);
    expect(_kopecks(tester, 'balance'), 850000);

    await tester.tap(find.byKey(const ValueKey('transaction-1')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('amount-field')), '2500');
    await tester.ensureVisible(find.byKey(const Key('save-transaction')));
    await tester.tap(find.byKey(const Key('save-transaction')));
    await _dismissMessages(tester);

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'balance'), 750000);

    await tester.tap(find.byKey(const ValueKey('transaction-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('delete-transaction')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await _dismissMessages(tester);

    expect(_kopecks(tester, 'balance'), 1000000);
    expect(_kopecks(tester, 'expense-total'), 0);
    expect(find.byKey(const ValueKey('transaction-1')), findsNothing);
  }, timeout: const Timeout(Duration(minutes: 2)));
}

int _kopecks(WidgetTester tester, String key) {
  return tester.widget<MoneyText>(find.byKey(Key(key))).kopecks;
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
