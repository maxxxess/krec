import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/checkout_controller.dart';
import '../core/app_colors.dart';
import '../core/app_text.dart';
import '../data/app_data.dart';
import 'glass_box.dart';

/// Selectable pill: course filters, Login / Register tabs and wallets.
class OptionPill extends StatelessWidget {
  const OptionPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.radius = 999,
    this.glow = false,
    this.plain = false,
    this.tall = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double radius;
  final bool glow; // blue shadow when selected
  final bool plain; // no glass when not selected (auth tabs)
  final bool tall; // 8px padding on all sides (wallets) instead of 16 x 4

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(radius.r);
    final button = Material(
      color: selected ? AppColors.primary : Colors.transparent,
      borderRadius: shape,
      child: InkWell(
        onTap: onTap,
        borderRadius: shape,
        hoverColor: selected ? AppColors.royalBlue : AppColors.surface,
        child: Padding(
          padding: tall
              ? EdgeInsets.all(8.r)
              : EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          child: SelectionContainer.disabled(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppText.labelLg.copyWith(
                color: selected ? AppColors.onPrimary : AppColors.text,
              ),
            ),
          ),
        ),
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      child: selected || plain
          ? DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: shape,
                boxShadow: [
                  if (selected && glow)
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.38),
                      offset: const Offset(0, 10),
                      blurRadius: 24,
                      spreadRadius: -6,
                    ),
                ],
              ),
              child: button,
            )
          : GlassBox(style: GlassStyle.pill, radius: radius, child: button),
    );
  }
}

/// bKash / Nagad / Rocket row.
class WalletPicker extends GetView<CheckoutController> {
  const WalletPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        spacing: 8.w,
        children: [
          for (final name in AppData.wallets)
            Expanded(
              child: OptionPill(
                label: name,
                selected: controller.wallet.value == name,
                onTap: () => controller.selectWallet(name),
                radius: 24,
                glow: true,
                tall: true,
              ),
            ),
        ],
      ),
    );
  }
}
