import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:family_budget/core/constants/app_info.dart';

class DataPolicyScreen extends StatelessWidget {
  const DataPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Политика данных')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            'Актуально на ${AppInfo.privacyPolicyUpdated}',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          for (final section in dataPolicySections) ...[
            Text(section.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(section.body),
            const SizedBox(height: 20),
          ],
          Text('Контакт', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          const SelectableText(AppInfo.privacyContactEmail),
          const SizedBox(height: 16),
          FilledButton.tonal(
            key: const Key('open-privacy-url'),
            onPressed: () => _open(AppInfo.privacyPolicyUrl),
            child: const Text('Открыть в браузере'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            key: const Key('write-privacy-email'),
            onPressed: () => _open(
              'mailto:${AppInfo.privacyContactEmail}?subject=${Uri.encodeComponent('Данные «Семейный бюджет»')}',
            ),
            child: const Text('Написать'),
          ),
        ],
      ),
    );
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class DataPolicySection {
  const DataPolicySection(this.title, this.body);

  final String title;
  final String body;
}

const dataPolicySections = <DataPolicySection>[
  DataPolicySection(
    'Кто обрабатывает данные',
    'Приложение «Семейный бюджет», пакет ru.aigardener.family_budget. Учёт ведётся на телефоне, сервера приложения нет. По вопросам данных напишите на valera7623@gmail.com.',
  ),
  DataPolicySection(
    'Какие данные обрабатываются',
    'На телефоне хранятся операции, категории, лимиты, повторяющиеся правила, цели, тема и переключатель напоминаний. Суммы записываются в рублях. Фото чека, если вы его приложили, лежит в папке приложения и никуда не отправляется. Напоминание о повторяющейся операции ставит локальное уведомление на этот телефон. Firebase Analytics получает события использования: открытие, версию, модель телефона и язык. Содержимое операций, суммы и фото в аналитику не отправляются. Рекламный идентификатор не собирается.',
  ),
  DataPolicySection(
    'Зачем нужны разрешения',
    'Камера и выбор фото нужны только для снимка чека, и только когда вы сами нажимаете кнопку. Уведомления нужны для напоминания в день операции, в 9:00, и только если переключатель в настройках включён. После перезагрузки телефона приложение восстанавливает уже запланированные напоминания. Интернет нужен, чтобы отправить события использования в Firebase Analytics и открыть страницу политики в браузере.',
  ),
  DataPolicySection(
    'Передача третьим лицам',
    'Рекламных сервисов нет. События использования уходят в Google Firebase Analytics. Операции, фото чеков и резервные копии остаются на телефоне, пока вы сами не копируете JSON или не передаёте файл. Страница политики открывается в браузере. Системное резервное копирование Android для этого приложения выключено.',
  ),
  DataPolicySection(
    'Срок хранения и удаление',
    'Операцию, категорию, лимит, правило и цель можно удалить в приложении. Удаление приложения стирает базу, фото чеков и резервные копии из его папки. Отдельного аккаунта нет, поэтому запрашивать удаление на сервере не нужно.',
  ),
  DataPolicySection(
    'Ограничение',
    'Приложение помогает вести домашний учёт. Оно не является банком, не считает налоги и не сверяет записи с выпиской.',
  ),
];
