import 'package:family_budget/core/date/date_keys.dart';

const _nominativeMonths = <String>[
  'январь',
  'февраль',
  'март',
  'апрель',
  'май',
  'июнь',
  'июль',
  'август',
  'сентябрь',
  'октябрь',
  'ноябрь',
  'декабрь',
];

const _genitiveMonths = <String>[
  'января',
  'февраля',
  'марта',
  'апреля',
  'мая',
  'июня',
  'июля',
  'августа',
  'сентября',
  'октября',
  'ноября',
  'декабря',
];

const _weekdays = <String>[
  'понедельник',
  'вторник',
  'среда',
  'четверг',
  'пятница',
  'суббота',
  'воскресенье',
];

String formatMonthTitle(DateTime month) {
  final name = _nominativeMonths[month.month - 1];
  return '${name[0].toUpperCase()}${name.substring(1)} ${month.year}';
}

String formatFullDate(DateTime date) {
  return '${date.day} ${_genitiveMonths[date.month - 1]} ${date.year}';
}

String formatDayGroup(DateTime date, DateTime now) {
  final today = dateOnly(now);
  final day = dateOnly(date);
  if (day == today) return 'Сегодня';
  if (day == today.subtract(const Duration(days: 1))) return 'Вчера';
  final weekday = _weekdays[date.weekday - 1];
  return '${date.day} ${_genitiveMonths[date.month - 1]}, $weekday';
}
