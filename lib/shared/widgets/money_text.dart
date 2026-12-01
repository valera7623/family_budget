import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/money/money.dart';

class MoneyText extends StatelessWidget {
  const MoneyText(
    this.kopecks, {
    super.key,
    this.signed = false,
    this.style,
  });

  final int kopecks;
  final bool signed;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final base = style ?? DefaultTextStyle.of(context).style;
    return Text(
      formatKopecks(kopecks, signed: signed),
      style: base.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}
