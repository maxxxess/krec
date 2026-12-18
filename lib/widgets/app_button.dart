import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/app_colors.dart';
import '../core/app_text.dart';
import 'glass_box.dart';

/// Pill button. `primary: true` is solid blue, `primary: false` is white glass.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.primary = true,
    this.leading,
    this.trailing,
    this.expand = false,
    this.paddingX = 24,
    this.paddingY = 8,
    this.glow = false,
    this.textColor,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;
  final IconData? leading;
  final IconData? trailing;
  final bool expand; // full width
  final double paddingX;
  final double paddingY;
  final bool glow; // .krec-btn-primary blue shadow
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final color = textColor ?? (primary ? AppColors.onPrimary : AppColors.text);
    final content = Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingX.w, vertical: paddingY.h),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8.w,
        children: [
          if (leading != null) Icon(leading, size: 16.sp, color: color),
          Flexible(
            child: SelectionContainer.disabled(
              child: Text(
                label,
                style: AppText.labelLg.copyWith(color: color),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          if (trailing != null) Icon(trailing, size: 16.sp, color: color),
        ],
      ),
    );

    final tappable = Material(
      color: primary ? AppColors.primary : Colors.transparent,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        hoverColor: primary ? AppColors.royalBlue : AppColors.surface,
        child: content,
      ),
    );

    return Semantics(
      button: true,
      child: primary
          ? DecoratedBox(
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                shadows: [
                  if (glow)
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.38),
                      offset: const Offset(0, 10),
                      blurRadius: 24,
                      spreadRadius: -6,
                    )
                  else
                    const BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2),
                ],
              ),
              child: tappable,
            )
          : GlassBox(radius: 999, child: tappable),
    );
  }
}
