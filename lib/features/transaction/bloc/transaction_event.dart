abstract class TransactionEvent {}

class TransactionInitialEvent extends TransactionEvent {}

class FetchTransactionsEvent extends TransactionEvent {}

class FilterTransactionsEvent extends TransactionEvent {
  final String filterType;
  FilterTransactionsEvent(this.filterType);
}
