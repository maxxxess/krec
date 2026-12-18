import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_colors.dart';
import '../core/app_routes.dart';
import '../core/app_text.dart';
import 'glass_box.dart';

/// Label + frosted text input.
class GlassField extends StatelessWidget {
  const GlassField({
    super.key,
    required this.label,
    required this.hint,
    this.prefix,
    this.obscure = false,
    this.mono = false,
    this.keyboardType,
  });

  final String label;
  final String hint;
  final Widget? prefix; // "+880" text or an icon
  final bool obscure;
  final bool mono; // Red Hat Mono text, for numbers and codes
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final style = (mono ? AppText.mono : AppText.bodyLg).copyWith(color: AppColors.text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        Text(label, style: AppText.labelLg),
        GlassBox(
          style: GlassStyle.pill,
          radius: 24,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            spacing: 8.w,
            children: [
              ?prefix,
              Expanded(
                child: TextField(
                  obscureText: obscure,
                  keyboardType: keyboardType,
                  style: style,
                  cursorColor: AppColors.primary,
                  decoration: InputDecoration.collapsed(
                    hintText: hint,
                    hintStyle: style.copyWith(color: AppColors.muted),
                  ).copyWith(isDense: true), // else IntrinsicHeight counts 48px
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Pill search bar of the navbar and the portal header.
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key, required this.hint, this.showFilterIcon = true});

  final String hint;
  final bool showFilterIcon;

  // Phase 1: opens the course list. Phase 2: real search.
  void _submit() => Get.toNamed(Routes.courses);

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.pill,
      radius: 999,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Row(
        spacing: 8.w,
        children: [
          Icon(Symbols.search, size: 16.sp, color: AppColors.textBody),
          Expanded(
            child: TextField(
              onSubmitted: (_) => _submit(),
              style: AppText.bodyMd.copyWith(color: AppColors.text),
              cursorColor: AppColors.primary,
              decoration: InputDecoration.collapsed(
                hintText: hint,
                hintStyle: AppText.bodyMd.copyWith(color: AppColors.muted),
              ).copyWith(isDense: true), // else IntrinsicHeight counts 48px
            ),
          ),
          if (showFilterIcon)
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: _submit,
                customBorder: const CircleBorder(),
                hoverColor: AppColors.iceBlue,
                child: SizedBox.square(
                  dimension: 28.r,
                  child: Icon(Symbols.tune, size: 16.sp, color: AppColors.primary),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
