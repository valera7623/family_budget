enum CashFlowType { expense, income }

extension CashFlowTypeLabels on CashFlowType {
  String get title => switch (this) {
    CashFlowType.expense => 'Расход',
    CashFlowType.income => 'Доход',
  };

  String get titlePlural => switch (this) {
    CashFlowType.expense => 'Расходы',
    CashFlowType.income => 'Доходы',
  };

  String get newTitle => switch (this) {
    CashFlowType.expense => 'Новый расход',
    CashFlowType.income => 'Новый доход',
  };

  String get savedTitle => switch (this) {
    CashFlowType.expense => 'Расход добавлен',
    CashFlowType.income => 'Доход добавлен',
  };
}
