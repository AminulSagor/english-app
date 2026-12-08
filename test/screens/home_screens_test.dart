@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vanglish/core/routes/app_routes.dart';

import '../helpers/screen_harness.dart';

/// Saves PNGs of the logged-in home and notifications to build/screens/.
/// Run: flutter test --tags screens --run-skipped --update-goldens
void main() {
  final outDir = Directory('build/screens')..createSync(recursive: true);
  Uri out(String name) => Uri.file('${outDir.absolute.path}${Platform.pathSeparator}$name.png');

  setUp(ScreenHarness.setUp);
  tearDown(ScreenHarness.tearDown);

  final screens = <String, (String route, double height)>{
    'home': (AppRoutes.home, 1640),
    'notifications': (AppRoutes.notifications, 1000),
  };

  for (final entry in screens.entries) {
    testWidgets(entry.key, (tester) async {
      final (route, height) = entry.value;
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, route, height: height);
      await expectLater(find.byType(MaterialApp), matchesGoldenFile(out(entry.key)));
      debugDisableShadows = true;
    });
  }
}
