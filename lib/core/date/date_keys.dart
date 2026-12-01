DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

int dateKeyOf(DateTime date) => date.year * 10000 + date.month * 100 + date.day;

DateTime dateFromKey(int key) {
  final year = key ~/ 10000;
  final month = (key ~/ 100) % 100;
  final day = key % 100;
  return DateTime(year, month, day);
}

int monthStartKey(DateTime month) => month.year * 10000 + month.month * 100 + 1;

int monthEndKey(DateTime month) => dateKeyOf(DateTime(month.year, month.month + 1, 0));

bool isSameMonth(DateTime a, DateTime b) => a.year == b.year && a.month == b.month;
