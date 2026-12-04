import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/app.dart';
import 'package:family_budget/core/database/isar_provider.dart';
import 'package:family_budget/core/database/open_database.dart';
import 'package:family_budget/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _startAnalytics();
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

Future<void> _startAnalytics() async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
    await FirebaseAnalytics.instance.logAppOpen();
  } catch (error, stackTrace) {
    debugPrint('Firebase Analytics не запущен: $error\n$stackTrace');
  }
}
