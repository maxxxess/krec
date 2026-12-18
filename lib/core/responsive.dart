import 'package:flutter/widgets.dart';

/// Same breakpoints as the HTML design (Tailwind sm / md / lg).
class Responsive {
  Responsive._();

  static const double sm = 640;
  static const double md = 768;
  static const double lg = 1024;

  static double _width(BuildContext context) => MediaQuery.sizeOf(context).width;

  static bool isMobile(BuildContext context) => _width(context) < md;
  static bool isDesktop(BuildContext context) => _width(context) >= lg;
  static bool isAtLeast(BuildContext context, double breakpoint) => _width(context) >= breakpoint;

  /// Picks a value for the current screen. Tablet falls back to mobile.
  static T value<T>(BuildContext context, {required T mobile, T? tablet, required T desktop}) {
    if (isDesktop(context)) return desktop;
    if (!isMobile(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Design size for ScreenUtil.
  /// From 390px up the scale is exactly 1, so 16.w is 16px like in the HTML.
  /// Phones smaller than 390px scale everything down a little so nothing overflows.
  static Size designSize(Size screen) {
    if (screen.isEmpty) return const Size(390, 844);
    final scale = (screen.width / 390).clamp(0.8, 1.0);
    return Size(screen.width / scale, screen.height / scale);
  }
}
