import 'dart:io';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/isar_category_repository.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/goals/data/isar_goal_repository.dart';
import 'package:family_budget/features/goals/domain/goal_rules.dart';
import 'package:family_budget/features/settings/data/file_backup_store.dart';
import 'package:family_budget/features/settings/data/isar_ledger_repository.dart';
import 'package:family_budget/features/settings/data/isar_settings_repository.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/backup_store.dart';
import 'package:family_budget/features/settings/domain/ledger_codec.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/transactions/data/isar_transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

import '../../support/isar_core.dart';

void main() {
  late Directory directory;
  late Isar isar;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeTestIsar();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('family_budget_settings');
    isar = await Isar.open(isarSchemas, directory: directory.path, name: 'settings');
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  test('снимок заменяет базу и не трогает её при плохом JSON', () async {
    final settings = IsarSettingsRepository(isar);
    final ledger = IsarLedgerRepository(isar);
    await settings.setTheme(AppThemePreference.dark);

    final categories = IsarCategoryRepository(isar);
    final products = await categories.add(
      const CategoryDraft(name: 'Продукты', kind: CashFlowType.expense, colorValue: 0xFF2E7D32, iconKey: 'shopping_basket'),
    );
    final transactions = IsarTransactionRepository(isar);
    await transactions.add(
      TransactionDraft(
        type: CashFlowType.expense,
        amountKopecks: 50000,
        categoryId: products,
        date: DateTime(2026, 11, 30),
        comment: 'хлеб',
      ),
    );
    final goals = IsarGoalRepository(isar);
    final goalId = await goals.add(const GoalDraft(name: 'Отпуск', targetKopecks: 1000000));
    await goals.contribute(
      ContributionDraft(goalId: goalId, amountKopecks: 250000, date: DateTime(2026, 11, 2)),
    );

    final original = await ledger.load();
    expect(original.theme, AppThemePreference.dark);
    expect(original.transactions.single.comment, 'хлеб');
    expect(original.goals.single.savedKopecks, 250000);

    expect(() => decodeLedger('{'), throwsA(isA<InvalidBackupException>()));
    expect((await ledger.load()).transactions.single.amountKopecks, 50000);

    final encoded = encodeLedger(original);
    await ledger.replace(
      const LedgerSnapshot(
        theme: AppThemePreference.light,
        remindersEnabled: false,
        categories: [],
        transactions: [],
        budgets: [],
        recurring: [],
        goals: [],
        contributions: [],
      ),
    );
    expect((await ledger.load()).transactions, isEmpty);
    expect((await ledger.load()).theme, AppThemePreference.light);
    expect((await ledger.load()).remindersEnabled, isFalse);

    await ledger.replace(decodeLedger(encoded));
    final restored = await ledger.load();
    expect(restored.theme, AppThemePreference.dark);
    expect(restored.remindersEnabled, isTrue);
    expect(restored.categories.single.name, 'Продукты');
    expect(restored.transactions.single.amountKopecks, 50000);
    expect(restored.goals.single.savedKopecks, 250000);
    expect(restored.contributions.single.amountKopecks, 250000);
  });

  test('файл копии читается и удаляется', () async {
    final folder = await Directory.systemTemp.createTemp('family_budget_backup_files');
    addTearDown(() async {
      if (folder.existsSync()) folder.deleteSync(recursive: true);
    });
    final store = FileBackupStore(directory: () async => folder);
    final saved = await store.save('{"format":"family-budget"}', now: DateTime(2026, 11, 30, 18, 55));
    expect(await store.read(saved.name), '{"format":"family-budget"}');
    expect((await store.list()).single.createdAt, DateTime(2026, 11, 30, 18, 55));
    await store.delete(saved.name);
    expect(await store.list(), isEmpty);
    expect(() => store.read(saved.name), throwsA(isA<BackupStoreException>()));
    expect(() => store.read('../secret.json'), throwsA(isA<BackupStoreException>()));
  });
}
