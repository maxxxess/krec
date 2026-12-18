import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_text.dart';
import '../../data/app_data.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/site_shell.dart';
import '../../widgets/small_widgets.dart';

/// Left navigation of the Student Portal. [onSection] scrolls to a card of the page.
class PortalSidebar extends StatelessWidget {
  const PortalSidebar({super.key, required this.onSection});

  final ValueChanged<String> onSection;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.portalCard,
      frost: true,
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 24.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: BrandMark(
                  subtitle: 'STUDENT PORTAL',
                  subtitleColor: AppColors.primary,
                  lineGap: 4,
                ),
              ),
              SizedBox(height: 16.h),
              const GlassDivider(),
              SizedBox(height: 24.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 4.h,
                children: [
                  _SideLink(
                    icon: Symbols.dashboard,
                    label: 'Portal Home',
                    selected: true,
                    onTap: () {},
                  ),
                  _SideLink(
                    icon: Symbols.menu_book,
                    label: 'My Courses',
                    onTap: () => Get.toNamed(Routes.courses),
                  ),
                  _SideLink(
                    icon: Symbols.psychology,
                    label: 'AI Learning & ICT',
                    onTap: () => onSection('ai'),
                  ),
                  _SideLink(
                    icon: Symbols.verified_user,
                    label: 'Visa Tracker',
                    onTap: () => onSection('visa'),
                  ),
                  _SideLink(
                    icon: Symbols.calendar_today,
                    label: 'Student Schedule',
                    onTap: () => onSection('schedule'),
                  ),
                  _SideLink(
                    icon: Symbols.support_agent,
                    label: 'Hotline Support',
                    onTap: () => Get.toNamed(Routes.contact),
                  ),
                ],
              ),
            ],
          ),
          GlassBox(
            style: GlassStyle.pill,
            radius: 24,
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4.h,
              children: [
                Text(
                  '24/7 STUDENT DESK',
                  style: AppText.labelSm.copyWith(color: AppColors.textBody),
                ),
                Text(AppData.phone, style: AppText.mono),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SideLink extends StatelessWidget {
  const _SideLink({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(24.r);
    final color = selected ? AppColors.onPrimary : AppColors.textBody;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          if (selected)
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.38),
              offset: const Offset(0, 10),
              blurRadius: 24,
              spreadRadius: -6,
            ),
        ],
      ),
      child: Material(
        color: selected ? AppColors.primary : Colors.transparent,
        borderRadius: shape,
        child: InkWell(
          onTap: onTap,
          borderRadius: shape,
          hoverColor: selected ? AppColors.royalBlue : AppColors.surface,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              spacing: 8.w,
              children: [
                Icon(icon, size: 16.sp, color: selected ? AppColors.onPrimary : AppColors.primary),
                Expanded(
                  child: SelectionContainer.disabled(
                    child: Text(label, style: AppText.labelLg.copyWith(color: color)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
