import 'package:flutter/material.dart';
import 'package:hotely/core/theme/app_theme.dart';

class SnackBarManager {
  static void showSuccess(BuildContext context, String message) {
    _showBaseSnackbar(
      context,
      message,
      backgroundColor: AppThemes.lightPrimary,
      icon: Icons.check_circle,
    );
  }

  static void showError(BuildContext context, String message) {
    _showBaseSnackbar(
      context,
      message,
      backgroundColor: AppThemes.lightError,
      icon: Icons.error_rounded,
    );
  }

  static void showInfo(BuildContext context, String message) {
    _showBaseSnackbar(
      context,
      message,
      backgroundColor: AppThemes.lightSecondary,
      icon: Icons.info_rounded,
    );
  }

  static void showWarning(BuildContext context, String message) {
    _showBaseSnackbar(
      context,
      message,
      backgroundColor: Colors.orangeAccent.shade700,
      icon: Icons.warning_amber_rounded,
    );
  }

  static void _showBaseSnackbar(
    BuildContext context,
    String message, {
    required Color backgroundColor,
    required IconData icon,
  }) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      elevation: 3,
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      duration: const Duration(seconds: 3),
      content: Row(
        children: [
          Icon(icon, color: AppThemes.lightOnPrimary, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: AppThemes.lightOnPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
