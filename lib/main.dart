import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:vanglish/app.dart';
import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/di/app_dependencies.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Fonts are bundled in assets/fonts, so never download them at runtime.
  GoogleFonts.config.allowRuntimeFetching = false;
  await EnvConfig.load();
  await AppDependencies.init();
  runApp(const App());
}
