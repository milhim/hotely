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

  static void _log<T>({
    required String message,
    Level level = Level.info,
  }) {
    final emoji = _getEmoji(level);
    final time = DateTime.now().toIso8601String().split('T').last;
    debugPrint('$emoji [${level.name}] $time: ${T.runtimeType} → $message');
  }

  // Helper methods for logging
  static void i<T>(String message) => _log<T>(message: message);
  static void d<T>(String message) => _log<T>(message: message, level: Level.debug);
  // void e(String message, [Object? error, StackTrace? stackTrace]) => _logger.severe(message, error, stackTrace);
}
