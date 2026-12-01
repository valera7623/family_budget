import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/router/app_routes.dart';
import 'package:family_budget/core/providers/repositories.dart';
import 'package:family_budget/features/settings/domain/app_theme_preference.dart';
import 'package:family_budget/features/settings/domain/backup_store.dart';
import 'package:family_budget/features/settings/domain/ledger_codec.dart';
import 'package:family_budget/features/settings/domain/ledger_snapshot.dart';
import 'package:family_budget/features/settings/presentation/settings_providers.dart';
import 'package:family_budget/shared/widgets/app_message.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _importController = TextEditingController();
  var _importOpen = false;
  var _busy = false;

  @override
  void dispose() {
    _importController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(themePreferenceProvider).value ?? AppThemePreference.system;
    final backups = ref.watch(backupListProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text('Тема', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: RadioGroup<AppThemePreference>(
              groupValue: theme,
              onChanged: (value) {
                if (!_busy) _setTheme(value);
              },
              child: Column(
                children: [
                  for (final preference in AppThemePreference.values)
                    RadioListTile<AppThemePreference>(
                      key: Key('theme-${preference.name}'),
                      value: preference,
                      title: Text(_themeLabel(preference)),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              key: const Key('reminders-enabled'),
              title: const Text('Напоминания'),
              subtitle: const Text('В день повторяющейся операции, в 9:00'),
              value: ref.watch(remindersEnabledProvider).value ?? true,
              onChanged: _busy
                  ? null
                  : (value) => ref.read(settingsRepositoryProvider).setReminders(value),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              key: const Key('open-data-policy'),
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Политика данных'),
              subtitle: const Text('Что остаётся на телефоне'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRoutes.dataPolicy),
            ),
          ),
          const SizedBox(height: 24),
          Text('Данные', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          FilledButton.tonal(
            key: const Key('export-json'),
            onPressed: _busy ? null : _export,
            child: const Text('Экспорт JSON'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            key: const Key('import-json'),
            onPressed: _busy ? null : () => setState(() => _importOpen = true),
            child: const Text('Импорт JSON'),
          ),
          if (_importOpen) ...[
            const SizedBox(height: 8),
            TextField(
              key: const Key('import-json-field'),
              controller: _importController,
              minLines: 4,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: 'JSON',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              key: const Key('apply-import'),
              onPressed: _busy ? null : _import,
              child: const Text('Заменить данные'),
            ),
          ],
          const SizedBox(height: 8),
          FilledButton(
            key: const Key('create-backup'),
            onPressed: _busy ? null : _createBackup,
            child: const Text('Создать резервную копию'),
          ),
          const SizedBox(height: 16),
          Text('Резервные копии', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          backups.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, stackTrace) => const Text('Не удалось прочитать копии'),
            data: (files) {
              if (files.isEmpty) {
                return const Padding(
                  key: Key('backups-empty'),
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Копий пока нет. Новая копия сохраняется на этом устройстве.'),
                );
              }
              return Column(
                children: [
                  for (final file in files)
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_backupTitle(file.createdAt), style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text('JSON на устройстве', style: Theme.of(context).textTheme.bodyMedium),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                key: ValueKey('restore-${file.name}'),
                                onPressed: _busy ? null : () => _restore(file.name),
                                icon: const Icon(Icons.restore),
                                label: const Text('Восстановить'),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                key: ValueKey('delete-${file.name}'),
                                onPressed: _busy ? null : () => _delete(file.name),
                                icon: const Icon(Icons.delete_outline),
                                label: const Text('Удалить'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _setTheme(AppThemePreference? preference) async {
    if (preference == null) return;
    await ref.read(settingsRepositoryProvider).setTheme(preference);
  }

  Future<void> _export() async {
    await _run(() async {
      final json = encodeLedger(await ref.read(ledgerRepositoryProvider).load());
      await Clipboard.setData(ClipboardData(text: json));
      _message('JSON скопирован');
    });
  }

  Future<void> _import() async {
    final raw = _importController.text.trim();
    if (raw.isEmpty) {
      _message('Вставьте JSON');
      return;
    }
    final LedgerSnapshot snapshot;
    try {
      snapshot = decodeLedger(raw);
    } on InvalidBackupException catch (error) {
      _message(error.message);
      return;
    }
    if (!await _confirm('Заменить текущие данные этим JSON?')) return;
    await _run(() async {
      await ref.read(ledgerRepositoryProvider).replace(snapshot);
      await ref.read(settingsRepositoryProvider).setTheme(snapshot.theme);
      ref.invalidate(backupListProvider);
      _importController.clear();
      setState(() => _importOpen = false);
      _message('Данные заменены');
    });
  }

  Future<void> _createBackup() async {
    await _run(() async {
      final json = encodeLedger(await ref.read(ledgerRepositoryProvider).load());
      await ref.read(backupStoreProvider).save(json);
      ref.invalidate(backupListProvider);
      _message('Резервная копия сохранена');
    });
  }

  Future<void> _restore(String name) async {
    if (!await _confirm('Заменить текущие данные этой копией?')) return;
    await _run(() async {
      final snapshot = decodeLedger(await ref.read(backupStoreProvider).read(name));
      await ref.read(ledgerRepositoryProvider).replace(snapshot);
      await ref.read(settingsRepositoryProvider).setTheme(snapshot.theme);
      _message('Копия восстановлена');
    });
  }

  Future<void> _delete(String name) async {
    await _run(() async {
      await ref.read(backupStoreProvider).delete(name);
      ref.invalidate(backupListProvider);
      _message('Копия удалена');
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } on InvalidBackupException catch (error) {
      _message(error.message);
    } on BackupStoreException catch (error) {
      _message(error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool> _confirm(String message) async {
    final answer = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Заменить данные?'),
          content: Text(message),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
            FilledButton(
              key: const Key('confirm-replace'),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Заменить'),
            ),
          ],
        );
      },
    );
    return answer ?? false;
  }

  void _message(String text) {
    if (!mounted) return;
    showAppMessage(context, text);
  }
}

String _themeLabel(AppThemePreference preference) {
  return switch (preference) {
    AppThemePreference.system => 'Как в системе',
    AppThemePreference.light => 'Светлая',
    AppThemePreference.dark => 'Тёмная',
  };
}

String _backupTitle(DateTime time) {
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');
  return '${formatFullDate(time)}, $hour:$minute';
}
