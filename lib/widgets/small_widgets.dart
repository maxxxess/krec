import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_colors.dart';
import '../core/app_text.dart';
import 'glass_box.dart';

/// Small rounded label. `AppBadge` is glass, `AppBadge.success` is green.
class AppBadge extends StatelessWidget {
  const AppBadge(
    this.label, {
    super.key,
    this.icon,
    this.color = AppColors.primary,
    this.wide = false,
    this.iconColor = AppColors.skyCyan,
  }) : success = false;

  const AppBadge.success(this.label, {super.key, this.icon})
    : color = AppColors.successText,
      wide = false,
      iconColor = AppColors.success,
      success = true;

  final String label;
  final IconData? icon;
  final Color color;
  final bool wide; // 16px side padding (section badges) instead of 8px
  final Color iconColor;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: wide ? 16.w : 8.w, vertical: 4.h);
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4.w,
      children: [
        if (icon != null) Icon(icon, size: 14.sp, color: iconColor),
        Flexible(
          child: Text(label, style: AppText.labelSm.copyWith(color: color)),
        ),
      ],
    );
    if (success) {
      return Container(
        padding: padding,
        decoration: const ShapeDecoration(color: AppColors.successBg, shape: StadiumBorder()),
        child: content,
      );
    }
    return GlassBox(style: GlassStyle.badge, radius: 999, padding: padding, child: content);
  }
}

/// 44px ice-blue square with a blue icon.
class IconTile extends StatelessWidget {
  const IconTile(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.r,
      height: 44.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Icon(icon, size: 22.sp, color: AppColors.primary),
    );
  }
}

/// Blue text link with an optional arrow, like "Learn More ->".
class TextLink extends StatelessWidget {
  const TextLink(this.label, {super.key, required this.onTap, this.icon});

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: InkWell(
        onTap: onTap,
        hoverColor: Colors.transparent,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4.w,
          children: [
            Flexible(
              child: SelectionContainer.disabled(
                child: Text(label, style: AppText.labelLg.copyWith(color: AppColors.primary)),
              ),
            ),
            if (icon != null) Icon(icon, size: 16.sp, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

/// 1px line used above card footers.
class GlassDivider extends StatelessWidget {
  const GlassDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(height: 1, color: AppColors.line);
}

/// Small glass pill with a back arrow, like "Back to Our Courses".
class BackPill extends StatelessWidget {
  const BackPill(this.label, {super.key, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: GlassBox(
        style: GlassStyle.pill,
        radius: 999,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            hoverColor: AppColors.surface,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4.w,
                children: [
                  Icon(Symbols.arrow_back, size: 16.sp, color: AppColors.text),
                  Flexible(
                    child: SelectionContainer.disabled(child: Text(label, style: AppText.labelLg)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
