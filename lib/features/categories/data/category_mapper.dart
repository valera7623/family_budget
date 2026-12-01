import 'package:family_budget/features/categories/data/category_record.dart';
import 'package:family_budget/features/categories/domain/category.dart';

Category toCategory(CategoryRecord record) {
  return Category(
    id: record.id,
    name: record.name,
    kind: record.kind,
    colorValue: record.colorValue,
    iconKey: record.iconKey,
    isDefault: record.isDefault,
    sortOrder: record.sortOrder,
  );
}
