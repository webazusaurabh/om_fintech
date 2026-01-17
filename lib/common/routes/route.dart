import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omabhinay_finance/screens/splash_screen/splash_screen.dart';
import 'package:omabhinay_finance/screens/auth/signup.dart';
import 'package:omabhinay_finance/screens/main_screens/main_navigation.dart';
import 'package:omabhinay_finance/screens/main_screens/webview_screen.dart';
import 'package:omabhinay_finance/features/home/bloc/home_bloc.dart';
import 'package:omabhinay_finance/features/notification/bloc/notification_bloc.dart';
import 'package:omabhinay_finance/features/transaction/bloc/transaction_bloc.dart';
import 'package:omabhinay_finance/features/profile/bloc/profile_bloc.dart';
import 'package:omabhinay_finance/di/locator.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String webview = '/webview';
  static const String main_navigation = '/main_navigation';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());
      case webview:
        final args = settings.arguments as Map<String, String>;
        return MaterialPageRoute(
          builder: (_) => WebviewScreen(
            title: args['title'] ?? 'Webview',
            url: args['url'] ?? 'https://www.google.com',
          ),
        );
      case main_navigation:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: sl<HomeBloc>()),
              BlocProvider.value(value: sl<NotificationBloc>()),
              BlocProvider.value(value: sl<TransactionBloc>()),
              BlocProvider.value(value: sl<ProfileBloc>()),
            ],
            child: const MainNavigationScreen(),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
