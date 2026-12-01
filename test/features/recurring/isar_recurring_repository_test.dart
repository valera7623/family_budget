import 'dart:io';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/isar_category_repository.dart';
import 'package:family_budget/features/categories/data/seed_categories.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/recurring/data/isar_recurring_repository.dart';
import 'package:family_budget/features/recurring/domain/recurring_confirm_mode.dart';
import 'package:family_budget/features/recurring/domain/recurring_rule.dart';
import 'package:family_budget/features/recurring/domain/recurring_rules.dart';
import 'package:family_budget/features/recurring/domain/recurring_scheduler.dart';
import 'package:family_budget/features/transactions/data/isar_transaction_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

import '../../support/isar_core.dart';

void main() {
  late Directory directory;
  late Isar isar;
  late IsarRecurringRepository rules;
  late IsarCategoryRepository categories;
  late IsarTransactionRepository transactions;
  late RecurringScheduler scheduler;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeTestIsar();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('family_budget_recurring');
    isar = await Isar.open(isarSchemas, directory: directory.path, name: 'recurring');
    await seedDefaultCategories(isar);
    rules = IsarRecurringRepository(isar);
    categories = IsarCategoryRepository(isar);
    transactions = IsarTransactionRepository(isar);
    scheduler = RecurringScheduler(rules: rules, transactions: transactions);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  test('автоматическое правило вносится один раз, ручное ждёт решения', () async {
    final all = await categories.watchAll().first;
    final utilities = all.firstWhere((item) => item.name == 'ЖКХ');
    final salary = all.firstWhere((item) => item.name == 'Зарплата');
    final today = DateTime(2026, 11, 30);

    final automaticId = await rules.add(
      RecurringDraft(
        name: 'Зарплата',
        type: CashFlowType.income,
        amountKopecks: 1000000,
        categoryId: salary.id,
        dayOfMonth: 5,
        confirmMode: RecurringConfirmMode.automatic,
      ),
    );
    final manualId = await rules.add(
      RecurringDraft(
        name: 'ЖКХ',
        type: CashFlowType.expense,
        amountKopecks: 200000,
        categoryId: utilities.id,
        dayOfMonth: 15,
        confirmMode: RecurringConfirmMode.manual,
      ),
    );

    expect(await scheduler.applyDueAutomatic(DateTime(2026, 11, 4)), 0);
    expect(await scheduler.applyDueAutomatic(today), 1);
    expect(await scheduler.applyDueAutomatic(today), 0);

    final posted = await transactions.watchByMonth(DateTime(2026, 11)).first;
    expect(posted.single.type, CashFlowType.income);
    expect(posted.single.date, DateTime(2026, 11, 5));
    expect(posted.single.comment, 'Зарплата');

    expect(
      () => scheduler.confirm(manualId, DateTime(2026, 11, 10)),
      throwsA(isA<InvalidRecurringException>()),
    );
    await scheduler.confirm(manualId, today);
    expect((await transactions.watchByMonth(DateTime(2026, 11)).first).length, 2);
    expect(
      () => scheduler.confirm(manualId, today),
      throwsA(isA<InvalidRecurringException>()),
    );

    final updated = await rules.findById(automaticId);
    expect(updated?.lastAppliedMonth, 11);
    await rules.update(
      RecurringRule(
        id: updated!.id,
        type: updated.type,
        amountKopecks: updated.amountKopecks,
        categoryId: updated.categoryId,
        comment: 'Аванс',
        dayOfMonth: updated.dayOfMonth,
        confirmMode: updated.confirmMode,
        isActive: updated.isActive,
        lastAppliedYear: updated.lastAppliedYear,
        lastAppliedMonth: updated.lastAppliedMonth,
      ),
    );
    expect((await rules.findById(automaticId))?.lastAppliedMonth, 11);
    expect(await scheduler.applyDueAutomatic(today), 0);
  });

  test('31-е февраля вносится в последний день, пропуск не создаёт операцию', () async {
    final all = await categories.watchAll().first;
    final club = all.firstWhere((item) => item.name == 'Дети');
    final id = await rules.add(
      RecurringDraft(
        name: 'Кружок',
        type: CashFlowType.expense,
        amountKopecks: 50000,
        categoryId: club.id,
        dayOfMonth: 31,
        confirmMode: RecurringConfirmMode.manual,
      ),
    );

    expect(await scheduler.applyDueAutomatic(DateTime(2026, 2, 28)), 0);
    await scheduler.skip(id, DateTime(2026, 2, 28));
    expect(await transactions.watchByMonth(DateTime(2026, 2)).first, isEmpty);
    expect((await rules.findById(id))?.lastAppliedMonth, 2);

    final subscription = await rules.add(
      RecurringDraft(
        name: 'Подписка',
        type: CashFlowType.expense,
        amountKopecks: 49900,
        categoryId: club.id,
        dayOfMonth: 31,
        confirmMode: RecurringConfirmMode.automatic,
      ),
    );
    expect(await scheduler.applyDueAutomatic(DateTime(2026, 2, 28)), 1);
    final operation = (await transactions.watchByMonth(DateTime(2026, 2)).first).single;
    expect(operation.date, DateTime(2026, 2, 28));
    expect(operation.comment, 'Подписка');
    expect(subscription, isPositive);
  });

  test('категорию с правилом нельзя удалить', () async {
    final categoryId = await categories.add(
      const CategoryDraft(
        name: 'Кружок',
        kind: CashFlowType.expense,
        colorValue: 0xFF1565C0,
        iconKey: 'children',
      ),
    );
    await rules.add(
      RecurringDraft(
        name: 'Секция',
        type: CashFlowType.expense,
        amountKopecks: 300000,
        categoryId: categoryId,
        dayOfMonth: 1,
        confirmMode: RecurringConfirmMode.manual,
      ),
    );
    expect(() => categories.delete(categoryId), throwsA(isA<InvalidCategoryException>()));

    final ruleId = (await rules.watchAll().first).single.id;
    await rules.delete(ruleId);
    await categories.delete(categoryId);
    expect(await categories.findById(categoryId), isNull);
  });
}
