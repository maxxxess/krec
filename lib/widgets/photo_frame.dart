import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_colors.dart';
import '../core/app_text.dart';
import '../core/responsive.dart';
import 'glass_box.dart';

/// Glass frame with a photo and a caption row. Used in the Home and About heroes.
class PhotoFrame extends StatelessWidget {
  const PhotoFrame({
    super.key,
    required this.asset,
    required this.alt,
    required this.caption,
    required this.code,
    this.icon,
    this.minPhotoHeight = 320,
  });

  final String asset;
  final String alt;
  final String caption;
  final String code; // mono text on the right
  final IconData? icon;
  final double minPhotoHeight;

  @override
  Widget build(BuildContext context) {
    final photo = ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: Image.asset(
        asset,
        width: double.infinity,
        fit: BoxFit.cover,
        semanticLabel: alt,
        errorBuilder: (_, _, _) => const ColoredBox(
          color: AppColors.iceBlue,
          child: Center(child: Icon(Symbols.school, size: 64, color: AppColors.primary)),
        ),
      ),
    );

    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(16.r),
      child: Column(
        children: [
          // Desktop: fills the height of the card beside it. Below that: fixed 4:3.
          if (Responsive.isDesktop(context))
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: Stack(
                  children: [
                    SizedBox(height: minPhotoHeight.h), // keeps the minimum height
                    Positioned.fill(child: photo),
                  ],
                ),
              ),
            )
          else
            AspectRatio(aspectRatio: 4 / 3, child: photo),
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16.w,
              children: [
                Flexible(
                  flex: 3,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8.w,
                    children: [
                      if (icon != null) Icon(icon, size: 18.sp, color: AppColors.primary),
                      Flexible(child: Text(caption, style: AppText.labelLg)),
                    ],
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: Text(code, style: AppText.mono, textAlign: TextAlign.end),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
