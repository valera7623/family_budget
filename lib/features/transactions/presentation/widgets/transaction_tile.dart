import 'package:material_ui/material_ui.dart';

import 'package:family_budget/core/format/russian_dates.dart';
import 'package:family_budget/core/money/cash_flow_type.dart';
import 'package:family_budget/features/categories/domain/category.dart';
import 'package:family_budget/features/categories/presentation/category_style.dart';
import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/shared/widgets/money_text.dart';
import 'package:family_budget/shared/widgets/stored_photo.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.category,
    this.onTap,
    this.showDate = false,
  });

  final FinanceTransaction transaction;
  final Category? category;
  final VoidCallback? onTap;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = category == null ? scheme.outline : colorForCategory(category!);
    final icon = category == null ? Icons.help_outline : iconForCategory(category!);
    final title = category?.name ?? 'Без категории';
    final subtitle = _subtitle();
    final amountColor = switch (transaction.type) {
      CashFlowType.expense => scheme.error,
      CashFlowType.income => scheme.primary,
    };

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleSmall),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (transaction.receiptPhotoPath != null) ...[
              const SizedBox(width: 8),
              ReceiptThumb(relativePath: transaction.receiptPhotoPath!),
            ],
            const SizedBox(width: 12),
            MoneyText(
              transaction.type == CashFlowType.expense
                  ? -transaction.amountKopecks
                  : transaction.amountKopecks,
              signed: true,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: amountColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _subtitle() {
    final comment = transaction.comment;
    if (!showDate) return comment;
    final date = formatFullDate(transaction.date);
    if (comment == null) return date;
    return '$date · $comment';
  }
}
