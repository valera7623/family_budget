import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/domain/category_catalog.dart';

class InvalidCategoryException implements Exception {
  const InvalidCategoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

const categoryNameMaxLength = 40;

class CategoryDraft {
  const CategoryDraft({
    required this.name,
    required this.kind,
    required this.colorValue,
    required this.iconKey,
  });

  final String name;
  final CashFlowType kind;
  final int colorValue;
  final String iconKey;
}

String normalizeCategoryName(String raw) {
  final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (name.isEmpty) {
    throw const InvalidCategoryException('Введите название');
  }
  if (name.length > categoryNameMaxLength) {
    throw const InvalidCategoryException('Название длиннее 40 символов');
  }
  return name;
}

void ensureCatalogSelection({required String iconKey, required int colorValue}) {
  if (!categoryIconKeys.contains(iconKey)) {
    throw const InvalidCategoryException('Выберите иконку');
  }
  if (!categoryColorValues.contains(colorValue)) {
    throw const InvalidCategoryException('Выберите цвет');
  }
}
