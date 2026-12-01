import 'dart:convert';

import 'package:family_budget/app.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/backup_store.dart';
import 'package:family_budget/features/settings/domain/ledger_codec.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/shared/widgets/money_text.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_ledger.dart';
import '../../support/fake_repositories.dart';

void main() {
  testWidgets('тема, JSON и резервная копия', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    String? clipboardText;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      switch (call.method) {
        case 'Clipboard.setData':
          clipboardText = (call.arguments as Map)['text'] as String?;
          return null;
        case 'Clipboard.getData':
          return <String, dynamic>{'text': clipboardText};
        default:
          return null;
      }
    });
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
    });

    final backups = _MemoryBackupStore();
    final categories = _categories();
    final categoryRepository = FakeCategoryRepository(categories);
    final transactions = FakeTransactionRepository(categories: categories);
    final budgets = FakeBudgetRepository(categories: categories);
    final recurring = FakeRecurringRepository(categories: categories);
    final goals = FakeGoalRepository();
    final settings = FakeSettingsRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          transactionRepositoryProvider.overrideWithValue(transactions),
          categoryRepositoryProvider.overrideWithValue(categoryRepository),
          budgetRepositoryProvider.overrideWithValue(budgets),
          recurringRepositoryProvider.overrideWithValue(recurring),
          goalRepositoryProvider.overrideWithValue(goals),
          settingsRepositoryProvider.overrideWithValue(settings),
          reminderGatewayProvider.overrideWithValue(FakeReminderGateway()),
          ledgerRepositoryProvider.overrideWithValue(
            FakeLedgerRepository(
              categories: categoryRepository,
              transactions: transactions,
              budgets: budgets,
              recurring: recurring,
              goals: goals,
              settings: settings,
            ),
          ),
          backupStoreProvider.overrideWithValue(backups),
        ],
        child: const FamilyBudgetApp(),
      ),
    );
    await tester.pumpAndSettle();

    await _add(tester, expense: true, amount: '500', categoryKey: 'category-1');
    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('theme-dark')));
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(find.text('Тёмная'))).brightness, Brightness.dark);
    expect(settings.current, AppThemePreference.dark);

    await tester.ensureVisible(find.byKey(const Key('create-backup')));
    await tester.tap(find.byKey(const Key('create-backup')));
    await _dismiss(tester);

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    await _add(tester, expense: false, amount: '2000', categoryKey: 'category-3');
    expect(_kopecks(tester, 'balance'), 150000);

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    final restore = find.byWidgetPredicate(
      (widget) =>
          widget.key is ValueKey<String> &&
          (widget.key! as ValueKey<String>).value.startsWith('restore-'),
    );
    await tester.ensureVisible(restore);
    await tester.tap(restore);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-replace')));
    await _dismiss(tester);

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'balance'), -50000);
    expect(_kopecks(tester, 'income-total'), 0);

    await tester.tap(find.text('Ещё'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('export-json')));
    await tester.tap(find.byKey(const Key('export-json')));
    await tester.pumpAndSettle();
    final exported = jsonDecode(clipboardText!) as Map<String, dynamic>;
    expect((exported['transactions'] as List).single['amount'], 50000);
    await _dismiss(tester);

    final replacement = encodeLedger(
      LedgerSnapshot(
        theme: AppThemePreference.light,
        remindersEnabled: true,
        categories: categories,
        transactions: [
          FinanceTransaction(
            id: 7,
            type: CashFlowType.income,
            amountKopecks: 10000,
            categoryId: 3,
            date: DateTime.now(),
            comment: null,
          ),
        ],
        budgets: const [],
        recurring: const [],
        goals: const [],
        contributions: const [],
      ),
    );
    await tester.ensureVisible(find.byKey(const Key('import-json')));
    await tester.tap(find.byKey(const Key('import-json')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('import-json-field')));
    await tester.enterText(find.byKey(const Key('import-json-field')), replacement);
    await tester.ensureVisible(find.byKey(const Key('apply-import')));
    await tester.tap(find.byKey(const Key('apply-import')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-replace')));
    await _dismiss(tester);
    expect(settings.current, AppThemePreference.light);
    expect(
      Theme.of(tester.element(find.text('Светлая', skipOffstage: false))).brightness,
      Brightness.light,
    );

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    expect(_kopecks(tester, 'income-total'), 10000);
    expect(_kopecks(tester, 'expense-total'), 0);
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
  await _dismiss(tester);
}

Future<void> _dismiss(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}

int _kopecks(WidgetTester tester, String key) {
  return tester.widget<MoneyText>(find.byKey(Key(key))).kopecks;
}

List<Category> _categories() {
  return [
    const Category(
      id: 1,
      name: 'Продукты',
      kind: CashFlowType.expense,
      colorValue: 0xFF2E7D32,
      iconKey: 'shopping_basket',
      isDefault: true,
      sortOrder: 0,
    ),
    const Category(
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

class _MemoryBackupStore implements BackupStore {
  final _files = <String, String>{};

  @override
  Future<BackupFile> save(String json, {DateTime? now}) async {
    final createdAt = now ?? DateTime.now();
    final name = 'backup-${createdAt.millisecondsSinceEpoch}.json';
    _files[name] = json;
    return BackupFile(name: name, createdAt: createdAt);
  }

  @override
  Future<List<BackupFile>> list() async {
    final files = [
      for (final entry in _files.entries)
        BackupFile(
          name: entry.key,
          createdAt: DateTime.fromMillisecondsSinceEpoch(int.parse(entry.key.substring(7, entry.key.length - 5))),
        ),
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return files;
  }

  @override
  Future<String> read(String name) async {
    final json = _files[name];
    if (json == null) throw const BackupStoreException('Копия не найдена');
    return json;
  }

  @override
  Future<void> delete(String name) async {
    _files.remove(name);
  }
}
