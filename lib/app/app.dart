import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/router/app_routes.dart';
import 'package:hotely/core/theme/app_theme.dart';
import 'package:hotely/features/auth/view_model/auth_cubit.dart';
import 'package:hotely/features/home/view_model/home_cubit.dart';
import 'package:hotely/features/splash/view_model/splash_cubit.dart';
import '../core/router/app_router.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SplashCubit(),
        ),
        // GoogleAuthCubit provider
        BlocProvider(
          create: (context) => AuthCubit(),
        ),
        BlocProvider(
          create: (context) => HomeCubit(),
        ),
      ],
      child: MaterialApp(
        title: 'Hotels App',
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        // darkTheme: AppTheme.darkTheme,
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: AppRoutes.splash,
      ),
    );
  }
}
