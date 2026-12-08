import 'dart:developer' as dev;

import 'package:flutter/foundation.dart';

/// The only logger allowed in the app (no print / debugPrint).
/// Logs nothing in release builds. Never pass tokens, passwords or private data.
abstract final class AppLogger {
  static const String _name = 'Banglish';

  static void log(String message, {String? tag}) {
    if (kReleaseMode) return;
    dev.log(message, name: tag ?? _name);
  }

  static void error(String message, {Object? error, StackTrace? stackTrace, String? tag}) {
    if (kReleaseMode) return;
    dev.log(message, name: tag ?? _name, error: error, stackTrace: stackTrace, level: 1000);
  }
}
