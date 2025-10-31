import 'package:flutter/material.dart';
import 'package:hotely/core/router/app_routes.dart';
import 'package:hotely/core/theme/app_theme.dart';

import '../widgets/home_page_contnet.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover Hotels'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
            icon: const CircleAvatar(
              backgroundColor: AppThemes.lightAccent,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: const HomeContent(),
    );
  }
}
