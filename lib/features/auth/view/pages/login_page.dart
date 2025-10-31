import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/router/app_routes.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/core/utils/snack_bar_manager.dart';
import 'package:hotely/core/widgets/custom_button.dart';
import 'package:hotely/core/widgets/loading_widget.dart';
import 'package:hotely/features/auth/view_model/auth_cubit.dart';
import 'package:hotely/features/home/view_model/home_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // const String logoImagePath = '';

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/auth_background.jpg",
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.black.withOpacity(0.25),
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  width: 360,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(90),
                          color: Theme.of(context).colorScheme.surface,
                        ),
                        child: Image.asset(
                          "assets/icons/logo.png",
                          width: 100,
                          height: 100,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Welcome to Hotely',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sign in to continue',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.85),
                            ),
                      ),
                      const SizedBox(height: 24),
                      BlocConsumer<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is GoogleAuthFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(state.message)),
                            );
                          }
                          if (state is GoogleAuthSuccess) {
                            SnackBarManager.showSuccess(context, "Signed In Success!");
                            BlocProvider.of<HomeCubit>(context).searchHotels("");
                            Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                          }
                        },
                        builder: (context, state) {
                          final isLoading = state is GoogleAuthLoading;
                          if (state is GoogleAuthLoading) {
                            return const LoadingWidget(
                              welcome: true,
                            );
                          }
                          return CustomButton(
                            onPressed: () => context.read<AuthCubit>().signInWithGoogle(),
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black87,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Icon(Icons.login, size: 22),
                                SizedBox(width: 8),
                                Text('Continue with Google',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    )),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'By continuing, you agree to our Terms and Privacy Policy.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white70,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
