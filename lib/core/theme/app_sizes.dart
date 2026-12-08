/// Shared radius and spacing values (design units, scale with ScreenUtil).
abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double card = 32;
  static const double navBar = 40;
  static const double pill = 48;
  static const double full = 9999;
}

abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 40;

  /// Horizontal padding for screen content.
  static const double screenHorizontal = 24;
}

/// Figma mobile frame size, used by ScreenUtil.
abstract final class AppDesignSize {
  static const double width = 390;
  static const double height = 844;
}
