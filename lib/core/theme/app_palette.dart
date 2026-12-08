import 'package:flutter/material.dart';

/// All app colours, taken from the Banglish Figma file.
/// Never use raw hex values in feature code; reference these instead.
abstract final class AppPalette {
  // Brand
  static const Color primary = Color(0xFF8349C2);
  static const Color primaryMid = Color(0xFF773CB6);
  static const Color primaryDark = Color(0xFF6A2EA9);
  static const Color primaryDeep = Color(0xFF7326B7);
  static const Color secondary = Color(0xFF7345A5);
  static const Color accent = Color(0xFF7E22CE);
  static const Color primaryLight = Color(0xFFBF86FF);
  static const Color primaryLighter = Color(0xFFE3C6FF);
  static const Color primarySoft = Color(0xFFB277F3);
  static const Color onPrimary = Color(0xFFFAEFFF);

  // Surfaces
  static const Color background = Color(0xFFF5F6F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFFEFF1F2);
  static const Color surfaceHigh = Color(0xFFE6E8EA);
  static const Color surfaceHighest = Color(0xFFE0E3E4);
  static const Color surfaceDim = Color(0xFFDADDDF);
  static const Color onboardingTop = Color(0xFFF5F0FF);

  // Text
  static const Color textPrimary = Color(0xFF2C2F30);
  static const Color textSecondary = Color(0xFF595C5D);
  static const Color textHint = Color(0xFFABADAE);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color tagTextDark = Color(0xFF350063);
  static const Color tagTextMid = Color(0xFF5D2F8F);

  // Lines
  static const Color outline = Color(0xFFABADAE);
  static const Color divider = Color(0x33ABADAE); // outline @ 20%
  static const Color border = Color(0x26ABADAE); // outline @ 15%
  static const Color cardBorder = Color(0x1AABADAE); // outline @ 10%
  static const Color indicatorInactive = Color(0xFFCBD5E1);

  // Status
  static const Color error = Color(0xFFB41340);
  static const Color live = Color(0xFFB70F29);
  static const Color onLive = Color(0xFFFFEFEE);
  static const Color success = Color(0xFF1E8E3E);
  static const Color warning = Color(0xFFE8A317);
  static const Color coral = Color(0xFFFF9190);
  static const Color rose = Color(0xFFF74B6D);

  // Shadows & overlays
  static const Color shadow = Color(0x0A000000); // black @ 4%
  static const Color shadowSoft = Color(0x1A000000); // black @ 10%
  static const Color cardShadow = Color(0x0F2C2F30); // text primary @ 6%
  static const Color primaryShadow = Color(0x33773CB6); // primary mid @ 20%
  static const Color scrim = Color(0x660C0F10); // near-black @ 40%
  static const Color glass = Color(0xCCFFFFFF); // white @ 80%
  static const Color navShadow = Color(0x14000000); // black @ 8%
  static const Color feedShadow = Color(0x0A2C2F30); // text primary @ 4%

  /// Main button gradient (left → right).
  static const LinearGradient primaryGradient = LinearGradient(colors: [primaryMid, primaryDark]);

  /// Diagonal brand gradient for badges and icons.
  static const LinearGradient primaryDiagonalGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryMid, primaryDark],
  );

  /// Language tag accents.
  static const Color blue = Color(0xFF2563EB);
  static const Color green = Color(0xFF16A34A);

  /// Online status dot.
  static const Color online = Color(0xFF10B981);

  /// Bottom navigation.
  static const Color navActiveBackground = Color(0xFFF3E8FF);
  static const Color navInactive = Color(0xFF94A3B8);

  /// Second stop of the "Notifications" title gradient.
  static const Color violet = Color(0xFFA855F7);

  /// Ring around recently visited rooms (purple → lilac → coral).
  static const LinearGradient storyRingGradient = LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [primaryMid, primaryLight, coral],
  );

  /// Lilac-to-white card wash (community update notifications).
  static const LinearGradient softVioletGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navActiveBackground, surface],
  );

  /// Title gradient on the notifications header.
  static const LinearGradient titleGradient = LinearGradient(colors: [accent, violet]);

  /// Soft violet glow used behind hero art.
  static const Color glow = Color(0x33BF86FF); // primary light @ 20%
}
