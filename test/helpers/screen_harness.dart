import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vanglish/core/di/app_dependencies.dart';
import 'package:vanglish/core/routes/app_pages.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_theme.dart';

/// Renders app screens with dummy data so they can be saved as PNGs
/// and compared with Figma.
abstract final class ScreenHarness {
  static bool _iconsLoaded = false;

  static Future<void> setUp() async {
    await _loadMaterialIcons();
    GoogleFonts.config.allowRuntimeFetching = false;
    Get.testMode = true;
    dotenv.loadFromString(
      envString: 'APP_ENV=prod\nBASE_URL=https://api.example.com\nUSE_MOCK_DATA=true',
    );
    SharedPreferences.setMockInitialValues({});
    await AppDependencies.init();
  }

  static void tearDown() => Get.reset();

  /// Opens [route] (with optional [arguments]) at a phone-sized viewport.
  static Future<void> pumpRoute(
    WidgetTester tester,
    String route, {
    Object? arguments,
    double height = AppDesignSize.height,
    Duration settleTime = const Duration(seconds: 1),
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = Size(AppDesignSize.width, height);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ScreenUtilInit(
        // Match the viewport so .h stays 1:1 with Figma even on tall captures.
        designSize: Size(AppDesignSize.width, height),
        minTextAdapt: true,
        builder: (context, child) => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          getPages: AppPages.pages,
          home: const SizedBox.shrink(),
        ),
      ),
    );
    Get.toNamed<void>(route, arguments: arguments);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    await tester.pump(settleTime);
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 100));
  }

  /// Tests don't load the Material icon font; read it from the Flutter SDK.
  static Future<void> _loadMaterialIcons() async {
    if (_iconsLoaded) return;
    final root = Platform.environment['FLUTTER_ROOT'];
    if (root == null) return;
    final file = File('$root/bin/cache/artifacts/material_fonts/materialicons-regular.otf');
    if (!file.existsSync()) return;
    final bytes = file.readAsBytesSync();
    final loader = FontLoader('MaterialIcons')..addFont(Future.value(ByteData.view(bytes.buffer)));
    await loader.load();
    _iconsLoaded = true;
  }

  /// Images, SVGs and fonts load with real async IO, outside fake time.
  static Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(() async {
      await GoogleFonts.pendingFonts();
      for (final element in find.byType(Image).evaluate()) {
        final image = element.widget as Image;
        await precacheImage(image.image, element);
      }
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pump();
  }
}
