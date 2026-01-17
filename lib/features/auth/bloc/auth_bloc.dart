import 'package:bloc/bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitialState()) {
    on<AuthInitialEvent>(_onAuthInitial);
  }

  Future<void> _onAuthInitial(
    AuthInitialEvent event,
    Emitter<AuthState> emit,
  ) async {
    // TODO: Implement auth initialization logic
  }
}
