import 'package:family_budget/features/statistics/domain/month_comparison.dart';
import 'package:family_budget/features/transactions/domain/month_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('сравнивает доходы, расходы и остаток с прошлым месяцем', () {
    const report = MonthComparison(
      current: MonthSummary(incomeKopecks: 1000000, expenseKopecks: 150000),
      previous: MonthSummary(incomeKopecks: 0, expenseKopecks: 0),
    );

    expect(report.incomeDifferenceKopecks, 1000000);
    expect(report.expenseDifferenceKopecks, 150000);
    expect(report.balanceDifferenceKopecks, 850000);
    expect(monthDeltaLabel(0), 'Как в прошлом месяце');
    expect(monthDeltaLabel(150000), 'На 1\u00A0500,00\u00A0₽ больше');
    expect(monthDeltaLabel(-850000), 'На 8\u00A0500,00\u00A0₽ меньше');
  });
}
