import 'package:bloc/bloc.dart';
import 'transaction_event.dart';
import 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  List<Map<String, dynamic>> transactions = [];

  TransactionBloc() : super(TransactionInitialState()) {
    on<TransactionInitialEvent>(_onTransactionInitial);
    on<FetchTransactionsEvent>(_onFetchTransactions);
    on<FilterTransactionsEvent>(_onFilterTransactions);
  }

  Future<void> _onTransactionInitial(
    TransactionInitialEvent event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoadedState(transactions));
  }

  Future<void> _onFetchTransactions(
    FetchTransactionsEvent event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoadingState());
    try {
      // TODO: Implement API call to fetch transactions
      await Future.delayed(const Duration(seconds: 1));
      emit(TransactionLoadedState(transactions));
    } catch (e) {
      emit(TransactionErrorState(e.toString()));
    }
  }

  Future<void> _onFilterTransactions(
    FilterTransactionsEvent event,
    Emitter<TransactionState> emit,
  ) async {
    // TODO: Implement transaction filtering logic
    emit(TransactionLoadedState(transactions));
  }
}
