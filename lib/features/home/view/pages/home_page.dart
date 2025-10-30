import 'package:flutter/material.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/constants.dart';
import 'package:hotely/features/auth/models/user_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = SharedPref.instance.getObject<UserModel>(K_USER_MODEL_KEY, UserModel.fromJson);
    return const Placeholder();
  }
}
