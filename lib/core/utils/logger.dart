import 'dart:developer';

import 'package:flutter/material.dart';

enum Level { info, debug, error }

class Logger {
  static String _getEmoji(Level level) {
    if (level == Level.error) return '💥';
    if (level == Level.debug) return '⚠️';
    if (level == Level.info) return 'ℹ️';
    return '🔹';
  }

  static void _log<T>({required String message, Level level = Level.info, StackTrace? stackTrace}) {
    final emoji = _getEmoji(level);
    final time = DateTime.now().toIso8601String().split('T').last;
    debugPrint('$emoji [${level.name}] $time: ${T.runtimeType} → $message');
  }

  // Helper methods for logging
  static void i(String message) => _log(message: message);
  static void d(String message) => _log(message: message, level: Level.debug);
  static void e(String message, {StackTrace? stackTrace}) => _log(
        message: message,
        level: Level.error,
        stackTrace: stackTrace,
      );
}
