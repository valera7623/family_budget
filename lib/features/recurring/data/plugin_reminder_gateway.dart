import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'package:family_budget/features/recurring/domain/recurring_reminder.dart';
import 'package:family_budget/features/recurring/domain/reminder_gateway.dart';

class PluginReminderGateway implements ReminderGateway {
  PluginReminderGateway({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  var _ready = false;

  @override
  Future<void> sync(List<PlannedReminder> reminders) async {
    try {
      final ready = await _ensureReady();
      if (!ready) return;
      await _plugin.cancelAll();
      if (reminders.isEmpty) return;
      await _requestPermission();
      for (final reminder in reminders) {
        await _plugin.zonedSchedule(
          id: reminder.id,
          title: reminder.title,
          body: reminder.body,
          scheduledDate: tz.TZDateTime.from(reminder.when.toUtc(), tz.UTC),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'recurring',
              'Повторяющиеся операции',
              channelDescription: 'Напоминание в день дохода или расхода',
            ),
            iOS: DarwinNotificationDetails(),
            macOS: DarwinNotificationDetails(),
          ),
        );
      }
    } on UnimplementedError {
      return;
    } on UnsupportedError {
      return;
    }
  }

  Future<bool> _ensureReady() async {
    if (_ready) return true;
    tzdata.initializeTimeZones();
    final initialized = await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
        macOS: DarwinInitializationSettings(),
        linux: LinuxInitializationSettings(defaultActionName: 'Открыть'),
        windows: WindowsInitializationSettings(
          appName: 'Семейный бюджет',
          appUserModelId: 'FamilyBudget.App',
          guid: '7c9e6679-7425-40de-944b-e07fc1f90ae7',
        ),
      ),
    );
    _ready = initialized ?? false;
    return _ready;
  }

  Future<void> _requestPermission() async {
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: false, sound: true);
    await _plugin
        .resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: false, sound: true);
  }
}
