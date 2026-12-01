import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/shared/widgets/money_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('ручное правило подтверждается, автоматическое вносится само', (tester) async {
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
    await tester.tap(find.byKey(const Key('open-recurring')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('recurring-empty')), findsOneWidget);

    await _createRule(
      tester,
      name: 'ЖКХ',
      amount: '2000',
      categoryKey: 'category-1',
    );
    expect(find.byKey(const Key('confirm-recurring-1')), findsOneWidget);

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('confirm-recurring-1')));
    await tester.tap(find.byKey(const Key('confirm-recurring-1')));
    await _dismissMessages(tester);
    expect(_kopecks(tester, 'balance'), -200000);
    expect(_kopecks(tester, 'expense-total'), 200000);
    expect(find.byKey(const Key('confirm-recurring-1')), findsNothing);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('transaction-1')),
        matching: find.textContaining('ЖКХ'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await _createRule(
      tester,
      name: 'Зарплата',
      amount: '10000',
      categoryKey: 'category-3',
      income: true,
      automatic: true,
    );

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'income-total'), 1000000);
    expect(_kopecks(tester, 'expense-total'), 200000);
    expect(_kopecks(tester, 'balance'), 800000);

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('recurring-row-2')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('recurring-active')));
    await tester.ensureVisible(find.byKey(const Key('save-recurring')));
    await tester.tap(find.byKey(const Key('save-recurring')));
    await _dismissMessages(tester);
    expect(find.textContaining('выключено'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('recurring-row-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('delete-recurring')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await _dismissMessages(tester);
    expect(find.text('ЖКХ'), findsNothing);
    expect(find.text('Зарплата'), findsOneWidget);
  }, timeout: const Timeout(Duration(minutes: 2)));
}

Future<void> _createRule(
  WidgetTester tester, {
  required String name,
  required String amount,
  required String categoryKey,
  bool income = false,
  bool automatic = false,
}) async {
  await tester.tap(find.byKey(const Key('add-recurring')));
  await tester.pumpAndSettle();
  if (income) {
    await tester.tap(find.text('Доход'));
    await tester.pumpAndSettle();
  }
  await tester.enterText(find.byKey(const Key('recurring-name-field')), name);
  await tester.enterText(find.byKey(const Key('recurring-amount-field')), amount);
  await tester.enterText(find.byKey(const Key('recurring-day-field')), '1');
  if (automatic) {
    await tester.tap(find.text('Автоматически'));
    await tester.pump();
  }
  await tester.ensureVisible(find.byKey(Key(categoryKey)));
  await tester.tap(find.byKey(Key(categoryKey)));
  await tester.pump();
  await tester.ensureVisible(find.byKey(const Key('save-recurring')));
  await tester.tap(find.byKey(const Key('save-recurring')));
  await _dismissMessages(tester);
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
