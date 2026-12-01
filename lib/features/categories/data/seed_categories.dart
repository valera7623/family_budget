import 'package:isar_community/isar.dart';

import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/data/category_record.dart';

typedef _Seed = ({String name, CashFlowType kind, int color, String iconKey});

int get defaultCategoryCount => _seeds.length;

final List<_Seed> _seeds = [
  (
    name: 'Продукты',
    kind: CashFlowType.expense,
    color: 0xFF2E7D32,
    iconKey: 'shopping_basket',
  ),
  (
    name: 'Кафе',
    kind: CashFlowType.expense,
    color: 0xFFEF6C00,
    iconKey: 'restaurant',
  ),
  (
    name: 'Транспорт',
    kind: CashFlowType.expense,
    color: 0xFF1565C0,
    iconKey: 'bus',
  ),
  (
    name: 'Жильё',
    kind: CashFlowType.expense,
    color: 0xFF6D4C41,
    iconKey: 'home',
  ),
  (
    name: 'ЖКХ',
    kind: CashFlowType.expense,
    color: 0xFF00838F,
    iconKey: 'utilities',
  ),
  (
    name: 'Здоровье',
    kind: CashFlowType.expense,
    color: 0xFFC62828,
    iconKey: 'health',
  ),
  (
    name: 'Дети',
    kind: CashFlowType.expense,
    color: 0xFF7B1FA2,
    iconKey: 'children',
  ),
  (
    name: 'Образование',
    kind: CashFlowType.expense,
    color: 0xFF3949AB,
    iconKey: 'education',
  ),
  (
    name: 'Одежда',
    kind: CashFlowType.expense,
    color: 0xFFAD1457,
    iconKey: 'clothes',
  ),
  (
    name: 'Связь',
    kind: CashFlowType.expense,
    color: 0xFF0277BD,
    iconKey: 'connection',
  ),
  (
    name: 'Подписки',
    kind: CashFlowType.expense,
    color: 0xFF5E35B1,
    iconKey: 'subscriptions',
  ),
  (
    name: 'Развлечения',
    kind: CashFlowType.expense,
    color: 0xFF00897B,
    iconKey: 'fun',
  ),
  (
    name: 'Подарки',
    kind: CashFlowType.expense,
    color: 0xFFD81B60,
    iconKey: 'gift',
  ),
  (
    name: 'Прочее',
    kind: CashFlowType.expense,
    color: 0xFF546E7A,
    iconKey: 'other',
  ),
  (
    name: 'Зарплата',
    kind: CashFlowType.income,
    color: 0xFF1B5E20,
    iconKey: 'salary',
  ),
  (
    name: 'Подработка',
    kind: CashFlowType.income,
    color: 0xFF1565C0,
    iconKey: 'work',
  ),
  (
    name: 'Подарки',
    kind: CashFlowType.income,
    color: 0xFFAD1457,
    iconKey: 'present',
  ),
  (
    name: 'Проценты',
    kind: CashFlowType.income,
    color: 0xFF00695C,
    iconKey: 'interest',
  ),
  (
    name: 'Прочее',
    kind: CashFlowType.income,
    color: 0xFF546E7A,
    iconKey: 'other',
  ),
];

List<CategoryRecord> buildDefaultCategories() {
  return [
    for (var index = 0; index < _seeds.length; index++)
      CategoryRecord()
        ..name = _seeds[index].name
        ..kind = _seeds[index].kind
        ..colorValue = _seeds[index].color
        ..iconKey = _seeds[index].iconKey
        ..isDefault = true
        ..sortOrder = index,
  ];
}

Future<void> seedDefaultCategories(Isar isar) async {
  if (await isar.categoryRecords.count() > 0) return;
  await isar.writeTxn(() => isar.categoryRecords.putAll(buildDefaultCategories()));
}
