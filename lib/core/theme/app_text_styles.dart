import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:vanglish/core/theme/app_palette.dart';

/// Project text styles from Figma.
/// Headings use Plus Jakarta Sans, body text uses Be Vietnam Pro.
/// Use `.copyWith(color: ...)` to change colour, never a new TextStyle.
abstract final class AppTextStyles {
  // Headings – Plus Jakarta Sans
  /// 40 ExtraBold, e.g. "Verification Code Sent".
  static TextStyle get heroLarge => _jakarta(40, FontWeight.w800, 50, letterSpacing: -1);

  /// 36 ExtraBold, e.g. "Forgot Password?".
  static TextStyle get hero => _jakarta(36, FontWeight.w800, 40, letterSpacing: -0.9);

  /// 32 Bold, e.g. "Set New Password".
  static TextStyle get displaySmall => _jakarta(32, FontWeight.w700, 40, letterSpacing: -0.8);

  /// 30 ExtraBold brand title, e.g. "Banglish".
  static TextStyle get displayLarge =>
      _jakarta(30, FontWeight.w800, 36, letterSpacing: -0.75, color: AppPalette.primary);

  /// 30 Bold, e.g. "Practice & Progress".
  static TextStyle get headlineLarge => _jakarta(30, FontWeight.w700, 37.5, letterSpacing: -0.75);

  /// 24 ExtraBold, e.g. "Join the Practice Community".
  static TextStyle get headlineStrong => _jakarta(24, FontWeight.w800, 30, letterSpacing: -0.6);

  /// 24 Bold, e.g. "Login to your account".
  static TextStyle get headlineMedium => _jakarta(24, FontWeight.w700, 32);

  /// 22 ExtraBold, promo card titles.
  static TextStyle get headlineSmall =>
      _jakarta(22, FontWeight.w800, 30, color: AppPalette.surface);

  /// 20 ExtraBold, feed headings such as "All Rooms".
  static TextStyle get titleLargeStrong => _jakarta(20, FontWeight.w800, 28);

  /// 18 ExtraBold, date group headings such as "Today".
  static TextStyle get sectionLabel =>
      _jakarta(18, FontWeight.w800, 28, letterSpacing: -0.45, color: AppPalette.textSecondary);

  static TextStyle get titleLarge => _jakarta(20, FontWeight.w700, 28);

  /// 18 Bold, large buttons and "Skip".
  static TextStyle get titleButton => _jakarta(18, FontWeight.w700, 28);

  static TextStyle get titleMedium => _jakarta(16, FontWeight.w700, 24);

  static TextStyle get titleSmall => _jakarta(14, FontWeight.w700, 20);

  /// 12 Bold uppercase, e.g. "24 ACTIVE ROOMS".
  static TextStyle get labelCaps =>
      _jakarta(12, FontWeight.w700, 16, letterSpacing: 1.2, color: AppPalette.textSecondary);

  // Body – Be Vietnam Pro
  /// 18 Regular paragraph, e.g. onboarding copy.
  static TextStyle get bodyXLarge => _vietnam(18, FontWeight.w400, 28);

  static TextStyle get bodyLarge =>
      _vietnam(16, FontWeight.w400, null, color: AppPalette.textPrimary);

  /// 16 Regular paragraph with relaxed line height.
  static TextStyle get bodyLargeRelaxed => _vietnam(16, FontWeight.w400, 26);

  static TextStyle get bodyMedium => _vietnam(14, FontWeight.w400, 20);

  static TextStyle get bodyMediumStrong => _vietnam(14, FontWeight.w500, 20);

  static TextStyle get bodySmall => _vietnam(12, FontWeight.w400, 16);

  static TextStyle get labelLarge =>
      _vietnam(14, FontWeight.w600, 20, color: AppPalette.textPrimary);

  static TextStyle get labelSmall => _vietnam(12, FontWeight.w600, 16, color: AppPalette.primary);

  /// 12 SemiBold Jakarta, small labels under room bubbles.
  static TextStyle get labelTiny => _jakarta(12, FontWeight.w600, 16);

  /// 11 Regular, names under avatars.
  static TextStyle get bodyTiny => _vietnam(11, FontWeight.w400, 16.5);

  /// 11 Bold uppercase with wide tracking, e.g. "LIMITED OFFER".
  static TextStyle get eyebrow => _jakarta(
    11,
    FontWeight.w700,
    14,
    letterSpacing: 1.4,
    color: AppPalette.onPrimary.withValues(alpha: 0.8),
  );

  /// 10 SemiBold, tags and "LIVE".
  static TextStyle get caption => _vietnam(10, FontWeight.w600, 15);

  /// Uppercase divider text, e.g. "OR, LOGIN WITH".
  static TextStyle get overline => GoogleFonts.beVietnamPro(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 1.2,
    color: AppPalette.textHint,
  );

  static TextStyle _jakarta(
    double size,
    FontWeight weight,
    double lineHeight, {
    double? letterSpacing,
    Color color = AppPalette.textPrimary,
  }) => GoogleFonts.plusJakartaSans(
    fontSize: size.sp,
    fontWeight: weight,
    height: lineHeight / size,
    letterSpacing: letterSpacing,
    color: color,
  );

  static TextStyle _vietnam(
    double size,
    FontWeight weight,
    double? lineHeight, {
    Color color = AppPalette.textSecondary,
  }) => GoogleFonts.beVietnamPro(
    fontSize: size.sp,
    fontWeight: weight,
    height: lineHeight == null ? null : lineHeight / size,
    color: color,
  );
}
