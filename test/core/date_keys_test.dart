import 'package:family_budget/core/date/date_keys.dart';
import 'package:family_budget/core/format/russian_dates.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ключи месяца включают последний день и февраль високосного года', () {
    expect(monthStartKey(DateTime(2026, 11)), 20261101);
    expect(monthEndKey(DateTime(2026, 11)), 20261130);
    expect(monthEndKey(DateTime(2026, 12)), 20261231);
    expect(monthEndKey(DateTime(2028, 2)), 20280229);
    expect(dateFromKey(20261130), DateTime(2026, 11, 30));
  });

  test('подписи дат на русском', () {
    expect(formatMonthTitle(DateTime(2026, 11)), 'Ноябрь 2026');
    expect(formatFullDate(DateTime(2026, 11, 30)), '30 ноября 2026');
    expect(
      formatDayGroup(DateTime(2026, 11, 30), DateTime(2026, 11, 30, 18)),
      'Сегодня',
    );
    expect(
      formatDayGroup(DateTime(2026, 11, 29), DateTime(2026, 11, 30)),
      'Вчера',
    );
    expect(
      formatDayGroup(DateTime(2026, 11, 2), DateTime(2026, 11, 30)),
      '2 ноября, понедельник',
    );
  });
}
