import 'dart:io';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/categories/data/seed_categories.dart';
import 'package:family_budget/features/transactions/data/isar_transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_rules.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

import '../../support/isar_core.dart';

void main() {
  late Directory directory;
  late Isar isar;
  late IsarTransactionRepository repository;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeTestIsar();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('family_budget_isar');
    isar = await Isar.open(isarSchemas, directory: directory.path, name: 'test');
    await seedDefaultCategories(isar);
    repository = IsarTransactionRepository(isar);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  test('месяц, комментарий и категория сохраняются в Isar', () async {
    expect(await isar.categoryRecords.count(), defaultCategoryCount);
    await seedDefaultCategories(isar);
    expect(await isar.categoryRecords.count(), defaultCategoryCount);

    final categories = await isar.categoryRecords.where().findAll();
    final products = categories.firstWhere((item) => item.name == 'Продукты');
    final salary = categories.firstWhere((item) => item.name == 'Зарплата');

    final months = <List<FinanceTransaction>>[];
    final subscription = repository.watchByMonth(DateTime(2026, 11)).listen(months.add);
    await _until(() => months.isNotEmpty);
    expect(months.last, isEmpty);

    final id = await repository.add(
      TransactionDraft(
        type: CashFlowType.expense,
        amountKopecks: 150050,
        categoryId: products.id,
        date: DateTime(2026, 11, 30, 23, 10),
        comment: '  хлеб  ',
      ),
    );
    await repository.add(
      TransactionDraft(
        type: CashFlowType.income,
        amountKopecks: 100,
        categoryId: salary.id,
        date: DateTime(2026, 12, 1),
      ),
    );
    await _until(() => months.isNotEmpty && months.last.length == 1);

    final stored = months.last.single;
    expect(stored.id, id);
    expect(stored.comment, 'хлеб');
    expect(stored.date, DateTime(2026, 11, 30));
    expect(stored.amountKopecks, 150050);

    await repository.update(stored.copyWith(amountKopecks: 200000, comment: '   '));
    await _until(() => months.last.single.amountKopecks == 200000);
    expect(months.last.single.comment, isNull);

    expect(
      () => repository.add(
        TransactionDraft(
          type: CashFlowType.expense,
          amountKopecks: 100,
          categoryId: salary.id,
          date: DateTime(2026, 11, 1),
        ),
      ),
      throwsA(isA<InvalidTransactionException>()),
    );

    await repository.delete(id);
    await _until(() => months.last.isEmpty);
    await subscription.cancel();
  });
}

Future<void> _until(bool Function() ready) async {
  for (var attempt = 0; attempt < 30; attempt++) {
    if (ready()) return;
    await pumpEventQueue();
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
  fail('База не прислала ожидаемое обновление');
}
