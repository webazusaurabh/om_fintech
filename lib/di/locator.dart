import 'package:get_it/get_it.dart';
import 'package:omabhinay_finance/features/auth/bloc/auth_bloc.dart';
import 'package:omabhinay_finance/features/home/bloc/home_bloc.dart';
import 'package:omabhinay_finance/features/transaction/bloc/transaction_bloc.dart';
import 'package:omabhinay_finance/features/notification/bloc/notification_bloc.dart';
import 'package:omabhinay_finance/features/profile/bloc/profile_bloc.dart';

final getIt = GetIt.instance;

void setupLocator() {
  // Register BLoCs
  getIt.registerSingleton<AuthBloc>(AuthBloc());
  getIt.registerSingleton<HomeBloc>(HomeBloc());
  getIt.registerSingleton<TransactionBloc>(TransactionBloc());
  getIt.registerSingleton<NotificationBloc>(NotificationBloc());
  getIt.registerSingleton<ProfileBloc>(ProfileBloc());
}

// Service Locator shortcut
T sl<T extends Object>() => getIt<T>();
