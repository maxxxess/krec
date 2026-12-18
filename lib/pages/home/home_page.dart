import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_text.dart';
import '../../core/responsive.dart';
import '../../data/app_data.dart';
import '../../data/models.dart';
import '../../widgets/app_button.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/photo_frame.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/site_shell.dart';
import '../../widgets/small_widgets.dart';
import 'learn_to_earn_section.dart';
import 'methods_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteShell(
      active: 'Home',
      showWave: true,
      children: [
        const _Hero(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 24.h,
          children: const [_Programs(), MethodsSection(), LearnToEarnSection()],
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      columns: Responsive.isDesktop(context) ? 2 : 1,
      children: const [
        _HeroCard(),
        PhotoFrame(
          asset: 'assets/images/hero.jpg',
          alt:
              'Bangladeshi students collaborating with a Korean tech mentor in a bright KREC AI and ICT lab',
          icon: Symbols.hub,
          caption: 'Bangladesh–Korea AI & Academic Bridge',
          code: 'KREC · DHAKA & SEOUL',
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    final title = Responsive.isDesktop(context) ? AppText.displayLg : AppText.displayLgMobile;
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 24.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.h,
            children: [
              const AppBadge('KREC GLOBAL EDUCATION PORTAL', icon: Symbols.star, wide: true),
              Text(AppData.homeTitle, style: title),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 635.w), // max-w-prose (65ch)
                child: Text(AppData.homeText, style: AppText.bodyLg),
              ),
            ],
          ),
          const _StatsRow(),
          Wrap(
            spacing: 16.w,
            runSpacing: 16.h,
            children: [
              AppButton(label: 'Enroll Online', onTap: () => Get.toNamed(Routes.courses)),
              AppButton(
                label: 'Book Counseling',
                primary: false,
                onTap: () => Get.toNamed(Routes.contact),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    const line = BorderSide(color: AppColors.line);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: const BoxDecoration(
        border: Border(top: line, bottom: line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.w,
        children: [
          for (final (i, stat) in AppData.homeStats.indexed)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4.h,
                children: [
                  Row(
                    spacing: 4.w,
                    children: [
                      if (i == 1) Icon(Symbols.verified, size: 18.sp, color: AppColors.primary),
                      Flexible(child: Text(stat.value, style: AppText.headlineMd)),
                    ],
                  ),
                  Text(stat.label, style: AppText.bodyMd),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Programs extends StatelessWidget {
  const _Programs();

  @override
  Widget build(BuildContext context) {
    final heading = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8.w,
      children: [
        Text('Explore Programs', style: AppText.headlineMd),
        Flexible(child: Text('— AI, ICT & South Korea Pathways', style: AppText.bodyMd)),
      ],
    );
    final link = TextLink(
      'View All Courses',
      icon: Symbols.arrow_forward,
      onTap: () => Get.toNamed(Routes.courses),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 24.h,
      children: [
        if (Responsive.isAtLeast(context, Responsive.sm))
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 16.w,
            children: [
              Flexible(child: heading),
              link,
            ],
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [heading, link],
          ),
        ResponsiveGrid(
          columns: Responsive.isAtLeast(context, Responsive.md) ? 3 : 1,
          children: [
            for (final (i, item) in AppData.programs.indexed)
              _ProgramCard(item: item, isVisa: i == AppData.programs.length - 1),
          ],
        ),
      ],
    );
  }
}

class _ProgramCard extends StatelessWidget {
  const _ProgramCard({required this.item, required this.isVisa});

  final InfoItem item;
  final bool isVisa;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(24.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16.h,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.w,
            children: [
              IconTile(item.icon),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4.h,
                  children: [
                    Text(item.title, style: AppText.titleLg),
                    Text(item.description, style: AppText.bodyMd),
                  ],
                ),
              ),
            ],
          ),
          Column(
            children: [
              const GlassDivider(),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 16.w,
                children: [
                  Flexible(
                    flex: 2,
                    child: TextLink(
                      'Learn More',
                      icon: Symbols.arrow_forward,
                      onTap: () => Get.toNamed(isVisa ? Routes.visa : Routes.courses),
                    ),
                  ),
                  Flexible(
                    flex: 3,
                    child: isVisa
                        ? AppBadge.success(item.tag, icon: Symbols.check_circle)
                        : AppBadge(item.tag, color: AppColors.text),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
