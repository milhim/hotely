import 'package:flutter/material.dart';
import 'package:hotely/core/theme/app_theme.dart';

class NoImageWidget extends StatelessWidget {
  const NoImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppThemes.lightAccent.withOpacity(0.4),
      child: const Center(
        child: Icon(Icons.hotel, size: 48, color: Colors.white),
      ),
    );
  }
}
