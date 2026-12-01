import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/router/app_router.dart';
import 'package:family_budget/core/theme/app_theme.dart';
import 'package:family_budget/features/recurring/presentation/recurring_providers.dart';
import 'package:family_budget/features/recurring/presentation/reminder_providers.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/presentation/settings_providers.dart';

class FamilyBudgetApp extends ConsumerWidget {
  const FamilyBudgetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final theme = ref.watch(themePreferenceProvider).value ?? AppThemePreference.system;
    ref.watch(recurringSyncProvider);
    ref.watch(reminderSyncProvider);
    return MaterialApp.router(
      title: 'Семейный бюджет',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeModeOf(theme),
      locale: const Locale('ru'),
      supportedLocales: const [Locale('ru')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: router,
    );
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = buildAppRouter();
  ref.onDispose(router.dispose);
  return router;
});

class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({required this.details, super.key});

  final String details;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Семейный бюджет',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      locale: const Locale('ru'),
      supportedLocales: const [Locale('ru')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.storage_outlined, size: 48),
                const SizedBox(height: 16),
                Text(
                  'Не удалось открыть локальную базу',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  details,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
