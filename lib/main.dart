import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/app.dart';
import 'package:family_budget/core/database/isar_provider.dart';
import 'package:family_budget/core/database/open_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final isar = await openDatabase();
    runApp(
      ProviderScope(
        overrides: [isarProvider.overrideWithValue(isar)],
        child: const FamilyBudgetApp(),
      ),
    );
  } catch (error, stackTrace) {
    debugPrint('Не удалось открыть базу: $error\n$stackTrace');
    runApp(StartupErrorApp(details: '$error'));
  }
}
