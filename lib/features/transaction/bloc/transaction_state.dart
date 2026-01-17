abstract class TransactionState {}

class TransactionInitialState extends TransactionState {}

class TransactionLoadingState extends TransactionState {}

class TransactionLoadedState extends TransactionState {
  final List<Map<String, dynamic>> transactions;
  TransactionLoadedState(this.transactions);
}

class TransactionErrorState extends TransactionState {
  final String message;
  TransactionErrorState(this.message);
}
