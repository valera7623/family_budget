import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_catalog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('своя категория добавляется, правится и удаляется', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          transactionRepositoryProvider.overrideWithValue(
            FakeTransactionRepository(categories: _categories()),
          ),
          categoryRepositoryProvider.overrideWithValue(FakeCategoryRepository(_categories())),
          budgetRepositoryProvider.overrideWithValue(
            FakeBudgetRepository(categories: _categories()),
          ),
          recurringRepositoryProvider.overrideWithValue(
            FakeRecurringRepository(categories: _categories()),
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
    await tester.tap(find.byKey(const Key('open-categories')));
    await tester.pumpAndSettle();
    expect(find.text('Продукты'), findsOneWidget);

    await tester.tap(find.byKey(const Key('add-category')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('save-category')));
    await tester.pump();
    expect(find.text('Введите название'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('category-name-field')), 'Продукты');
    await tester.tap(find.byKey(const Key('save-category')));
    await tester.pump();
    expect(find.text('Категория с таким названием уже есть'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('category-name-field')), 'Кружок');
    await tester.tap(find.byKey(const Key('icon-children')));
    await tester.tap(find.byKey(Key('color-${categoryColorValues[5]}')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('save-category')));
    await tester.tap(find.byKey(const Key('save-category')));
    await _dismissMessages(tester);

    expect(find.text('Кружок'), findsOneWidget);
    expect(find.text('Своя'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('category-row-4')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('category-name-field')), 'Секция');
    await tester.ensureVisible(find.byKey(const Key('save-category')));
    await tester.tap(find.byKey(const Key('save-category')));
    await _dismissMessages(tester);

    expect(find.text('Секция'), findsOneWidget);
    expect(find.text('Кружок'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('category-row-4')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('delete-category')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Удалить'));
    await _dismissMessages(tester);
    expect(find.text('Секция'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('category-row-1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('delete-category')), findsNothing);
    expect(find.text('Продукты'), findsWidgets);
  }, timeout: const Timeout(Duration(minutes: 2)));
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
