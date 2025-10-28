import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/features/auth/view_model/auth_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    const String logoImagePath = '';

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image (optional)
          // if (backgroundImagePath.isNotEmpty)
          Image.asset(
            "auth_background.jpg",
            fit: BoxFit.cover,
          ),
          // else
          // Container(
          //   decoration: const BoxDecoration(
          //     gradient: LinearGradient(
          //       begin: Alignment.topLeft,
          //       end: Alignment.bottomRight,
          //       colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          //     ),
          //   ),
          // ),

          // Dim/shade overlay without hurting visibility
          Container(
            color: Colors.black.withOpacity(0.25),
          ),

          // Glassmorphism card with logo and button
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
                      // Company logo
                      if (logoImagePath.isNotEmpty)
                        Image.asset(
                          logoImagePath,
                          width: 88,
                          height: 88,
                        )
                      else
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary],
                            ),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: Icon(
                                  Icons.location_city_outlined,
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  size: 32,
                                ),
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: Icon(
                                  Icons.hotel,
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  size: 32,
                                ),
                              )
                            ],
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
                          if (state is GoogleAuthSuccess) {}
                        },
                        builder: (context, state) {
                          final isLoading = state is GoogleAuthLoading;
                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black87,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: isLoading ? null : () => context.read<AuthCubit>().signInWithGoogle(),
                              icon: Container(
                                width: 22,
                                height: 22,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(''), // leave empty; user will supply
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              label: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const SizedBox(width: 4),
                                  Text(
                                    isLoading ? 'Signing in…' : 'Continue with Google',
                                    style: const TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(width: 12),
                                  if (isLoading)
                                    const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                ],
                              ),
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
