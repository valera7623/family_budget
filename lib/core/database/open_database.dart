import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'package:family_budget/core/database/isar_schemas.dart';
import 'package:family_budget/features/categories/data/seed_categories.dart';

Future<Isar> openDatabase() async {
  final directory = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    isarSchemas,
    directory: directory.path,
    name: 'family_budget',
    relaxedDurability: false,
  );
  await seedDefaultCategories(isar);
  return isar;
}
