import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

/// One getter for each text token of the design. Change colour with
/// `AppText.bodyMd.copyWith(color: ...)`. Never write a raw TextStyle in a page.
class AppText {
  AppText._();

  static TextStyle _style(
    String family,
    double size,
    double line,
    FontWeight weight, {
    double spacing = 0,
    Color color = AppColors.text,
  }) {
    return TextStyle(
      fontFamily: family,
      // AfacadFlux has the arrow and dot glyphs, NotoSansBengali has the taka sign.
      fontFamilyFallback: const ['AfacadFlux', 'NotoSansBengali'],
      fontSize: size.sp,
      height: line / size,
      leadingDistribution: TextLeadingDistribution.even, // same as CSS
      fontWeight: weight,
      letterSpacing: spacing,
      color: color,
      decoration: TextDecoration.none,
    );
  }

  static const _head = 'AfacadFlux';
  static const _body = 'RadioCanadaBig';
  static const _mono = 'RedHatMono';

  // Headings
  static TextStyle get displayLg => _style(_head, 48, 54, FontWeight.w700, spacing: -0.75);
  static TextStyle get displayLgMobile => _style(_head, 32, 38, FontWeight.w700, spacing: -0.5);
  static TextStyle get headlineLg => _style(_head, 36, 44, FontWeight.w700, spacing: -0.5);
  static TextStyle get headlineLgMobile => _style(_head, 26, 32, FontWeight.w700, spacing: -0.25);
  static TextStyle get headlineMd => _style(_head, 28, 34, FontWeight.w600, spacing: -0.25);
  static TextStyle get titleLg => _style(_head, 22, 28, FontWeight.w600);
  static TextStyle get titleMd => _style(_head, 18, 24, FontWeight.w600);

  // Body
  static TextStyle get bodyLg => _style(_body, 16, 26, FontWeight.w400, color: AppColors.textBody);
  static TextStyle get bodyMd => _style(_body, 14, 22, FontWeight.w400, color: AppColors.textBody);

  // Labels: buttons, links, badges, form labels
  static TextStyle get labelLg => _style(_body, 14, 20, FontWeight.w600, spacing: 0.1);
  static TextStyle get labelSm => _style(_body, 12, 16, FontWeight.w600, spacing: 0.2);

  // Codes, phone numbers, times
  static TextStyle get mono => _style(_mono, 13, 18, FontWeight.w500, color: AppColors.primary);
}
