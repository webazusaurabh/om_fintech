import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/home/bloc/home_bloc.dart';
import 'features/transaction/bloc/transaction_bloc.dart';
import 'common/theme/app_theme.dart';
import 'common/routes/route.dart';
import 'di/locator.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<HomeBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<TransactionBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Recharge App',
        debugShowCheckedModeBanner: false,

        // 🌗 Theme
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,

        // 🧭 Navigation
        onGenerateRoute: AppRoutes.generateRoute,

        // 🚀 First Screen
        initialRoute: AppRoutes.splash,
      ),
    );
  }
}
