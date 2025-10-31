import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/router/app_routes.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/theme/app_theme.dart';
import 'package:hotely/core/utils/constants.dart';
import 'package:hotely/core/utils/snack_bar_manager.dart';
import 'package:hotely/core/widgets/loading_widget.dart';
import 'package:hotely/features/auth/models/user_model.dart';
import 'package:hotely/features/auth/services/auth_service.dart';
import 'package:hotely/features/auth/view_model/auth_cubit.dart';
import 'package:hotely/features/home/view/widgets/profile_header.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UserModel? user;

  @override
  void initState() {
    super.initState();
    user = SharedPref.instance.getObject<UserModel>(
      K_USER_MODEL_KEY,
      UserModel.fromJson,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProfileHeader(user: user),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person_outline),
                      title: const Text('Name'),
                      subtitle: Text(user?.displayName ?? '—'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.email_outlined),
                      title: const Text('Email'),
                      subtitle: Text(user?.email ?? '—'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.verified_outlined),
                      title: const Text('Email verified'),
                      subtitle: Text((user?.isEmailVerified ?? false) ? 'Yes' : 'No'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is LogoutSuccess) {
                    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.splash, (route) => false);
                  } else if (state is LogoutFailure) {
                    SnackBarManager.showError(context, "Error Logging out!");
                  }
                },
                builder: (context, state) {
                  final isLoading = state is LogoutLoading;
                  return isLoading
                      ? const LoadingWidget()
                      : FilledButton.icon(
                          onPressed: () async {
                            await BlocProvider.of<AuthCubit>(context).signOutAndClearCache();
                          },
                          icon: const Icon(Icons.logout),
                          label: const Text('Sign out'),
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
