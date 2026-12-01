import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/domain/category_rules.dart';

abstract class CategoryRepository {
  Stream<List<Category>> watchAll();

  Future<Category?> findById(int id);

  Future<int> add(CategoryDraft draft);

  Future<void> update(Category category);

  Future<void> delete(int id);
}
