import 'dart:io';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/budgets/data/isar_budget_repository.dart';
import 'package:family_budget/features/budgets/domain/budget_rules.dart';
import 'package:family_budget/features/categories/data/isar_category_repository.dart';
import 'package:family_budget/features/categories/data/seed_categories.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

import '../../support/isar_core.dart';

void main() {
  late Directory directory;
  late Isar isar;
  late IsarBudgetRepository budgets;
  late IsarCategoryRepository categories;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeTestIsar();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('family_budget_limits');
    isar = await Isar.open(isarSchemas, directory: directory.path, name: 'limits');
    await seedDefaultCategories(isar);
    budgets = IsarBudgetRepository(isar);
    categories = IsarCategoryRepository(isar);
  });

  tearDown(() async {
    await isar.close(deleteFromDisk: true);
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  test('лимит месяца обновляется и не виден в другом месяце', () async {
    final all = await categories.watchAll().first;
    final products = all.firstWhere((item) => item.name == 'Продукты');
    final salary = all.firstWhere((item) => item.kind == CashFlowType.income && item.name == 'Зарплата');

    final id = await budgets.save(
      BudgetDraft(categoryId: products.id, year: 2026, month: 11, limitKopecks: 100000),
    );
    final updated = await budgets.save(
      BudgetDraft(categoryId: products.id, year: 2026, month: 11, limitKopecks: 200000),
    );
    expect(updated, id);

    final november = await budgets.watchMonth(DateTime(2026, 11)).first;
    expect(november.single.limitKopecks, 200000);
    expect(await budgets.watchMonth(DateTime(2026, 12)).first, isEmpty);

    expect(
      () => budgets.save(
        BudgetDraft(categoryId: salary.id, year: 2026, month: 11, limitKopecks: 100000),
      ),
      throwsA(isA<InvalidBudgetException>()),
    );
    expect(
      () => budgets.save(
        BudgetDraft(categoryId: products.id, year: 2026, month: 11, limitKopecks: 0),
      ),
      throwsA(isA<InvalidBudgetException>()),
    );

    await budgets.delete(id);
    expect(await budgets.findFor(products.id, 2026, 11), isNull);
  });

  test('удаление своей категории убирает её лимиты', () async {
    final categoryId = await categories.add(
      const CategoryDraft(
        name: 'Кружок',
        kind: CashFlowType.expense,
        colorValue: 0xFF1565C0,
        iconKey: 'children',
      ),
    );
    await budgets.save(
      BudgetDraft(categoryId: categoryId, year: 2026, month: 11, limitKopecks: 50000),
    );
    await categories.delete(categoryId);
    expect(await budgets.watchMonth(DateTime(2026, 11)).first, isEmpty);
  });
}
