import 'package:family_budget/core/money/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('парсит рубли и копейки без двоичной ошибки', () {
    expect(parseRublesToKopecks('1500'), 150000);
    expect(parseRublesToKopecks('1 500,50'), 150050);
    expect(parseRublesToKopecks('1500.5'), 150050);
    expect(parseRublesToKopecks('0,07'), 7);
    expect(parseRublesToKopecks('+10'), 1000);
    expect(parseRublesToKopecks('10.'), 1000);
  });

  test('отклоняет пустую, отрицательную и слишком длинную сумму', () {
    expect(parseRublesToKopecks(''), isNull);
    expect(parseRublesToKopecks('0'), 0);
    expect(parseRublesToKopecks('-5'), isNull);
    expect(parseRublesToKopecks('10.555'), isNull);
    expect(parseRublesToKopecks('100000000'), isNull);
  });

  test('форматирует копейки по-русски', () {
    expect(formatKopecks(0), '0,00\u00A0₽');
    expect(formatKopecks(150050), '1\u00A0500,50\u00A0₽');
    expect(formatKopecks(-150050, signed: true), '−1\u00A0500,50\u00A0₽');
    expect(formatKopecks(150050, signed: true), '+1\u00A0500,50\u00A0₽');
    expect(formatKopecks(100000000), '1\u00A0000\u00A0000,00\u00A0₽');
    expect(formatKopecksForInput(150000), '1500');
    expect(formatKopecksForInput(150050), '1500,50');
  });
}
