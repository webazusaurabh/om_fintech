import 'package:bloc/bloc.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitialState()) {
    on<HomeInitialEvent>(_onHomeInitial);
    on<FetchHomeDataEvent>(_onFetchHomeData);
  }

  Future<void> _onHomeInitial(
    HomeInitialEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadedState({
      'balance': '₹50,000',
      'recentTransactions': [],
    }));
  }

  Future<void> _onFetchHomeData(
    FetchHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    try {
      // TODO: Implement API call to fetch home data
      await Future.delayed(const Duration(seconds: 1));
      emit(HomeLoadedState({
        'balance': '₹50,000',
        'recentTransactions': [],
      }));
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}
