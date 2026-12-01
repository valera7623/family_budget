import 'dart:io';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/isar_category_repository.dart';
import 'package:family_budget/features/categories/data/seed_categories.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:family_budget/features/transactions/data/isar_transaction_repository.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

import '../../support/isar_core.dart';

void main() {
  late Directory directory;
  late Isar isar;
  late IsarCategoryRepository categories;
  late IsarTransactionRepository transactions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeTestIsar();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('family_budget_categories');
    isar = await Isar.open(isarSchemas, directory: directory.path, name: 'categories');
    await seedDefaultCategories(isar);
    categories = IsarCategoryRepository(isar);
    transactions = IsarTransactionRepository(isar);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  test('своя категория создаётся, правится и удаляется, пока пустая', () async {
    final products = (await categories.watchAll().first).firstWhere((item) => item.name == 'Продукты');
    expect(
      () => categories.delete(products.id),
      throwsA(isA<InvalidCategoryException>()),
    );

    final id = await categories.add(
      const CategoryDraft(
        name: '  Кружок  ',
        kind: CashFlowType.expense,
        colorValue: 0xFF1565C0,
        iconKey: 'children',
      ),
    );
    final created = await categories.findById(id);
    expect(created?.name, 'Кружок');
    expect(created?.isDefault, isFalse);
    expect(created?.iconKey, 'children');

    expect(
      () => categories.add(
        const CategoryDraft(
          name: 'кружок',
          kind: CashFlowType.expense,
          colorValue: 0xFF1565C0,
          iconKey: 'children',
        ),
      ),
      throwsA(isA<InvalidCategoryException>()),
    );
    expect(
      () => categories.add(
        const CategoryDraft(
          name: 'Сад',
          kind: CashFlowType.expense,
          colorValue: 0xFF1565C0,
          iconKey: 'missing',
        ),
      ),
      throwsA(isA<InvalidCategoryException>()),
    );

    await categories.update(
      Category(
        id: created!.id,
        name: 'Секция',
        kind: created.kind,
        colorValue: created.colorValue,
        iconKey: 'education',
        isDefault: created.isDefault,
        sortOrder: created.sortOrder,
      ),
    );
    expect((await categories.findById(id))?.name, 'Секция');

    await transactions.add(
      TransactionDraft(
        type: CashFlowType.expense,
        amountKopecks: 50000,
        categoryId: id,
        date: DateTime(2026, 11, 30),
      ),
    );
    expect(() => categories.delete(id), throwsA(isA<InvalidCategoryException>()));

    final operation = (await transactions.watchByMonth(DateTime(2026, 11)).first).single;
    await transactions.delete(operation.id);
    await categories.delete(id);
    expect(await categories.findById(id), isNull);
  });
}
