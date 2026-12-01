import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:family_budget/features/transactions/domain/finance_transaction.dart';
import 'package:family_budget/features/transactions/domain/transaction_repository.dart';

void showDeletedTransactionMessage({
  required BuildContext context,
  required TransactionRepository repository,
  required FinanceTransaction transaction,
  Future<void> Function()? onForget,
}) {
  final snack = ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text('Операция удалена'),
      action: SnackBarAction(
        label: 'Отменить',
        onPressed: () {
          unawaited(
            repository.add(
              TransactionDraft(
                type: transaction.type,
                amountKopecks: transaction.amountKopecks,
                categoryId: transaction.categoryId,
                date: transaction.date,
                comment: transaction.comment,
                receiptPhotoPath: transaction.receiptPhotoPath,
              ),
            ),
          );
        },
      ),
    ),
  );
  if (onForget == null || transaction.receiptPhotoPath == null) return;
  unawaited(
    snack.closed.then((reason) {
      if (reason != SnackBarClosedReason.action) return onForget();
    }),
  );
}
