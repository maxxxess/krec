import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../controllers/courses_controller.dart';
import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_text.dart';
import '../../core/responsive.dart';
import '../../data/app_data.dart';
import '../../data/models.dart';
import '../../widgets/app_button.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/option_pill.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/site_shell.dart';
import '../../widgets/small_widgets.dart';

class CoursesPage extends GetView<CoursesController> {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteShell(
      active: 'Our Courses',
      anchors: const {'visa': 1},
      children: [
        const _Header(),
        Obx(() {
          final courses = controller.visibleCourses;
          if (courses.isEmpty) return const _EmptyCard();
          return ResponsiveGrid(
            columns: Responsive.value(context, mobile: 1, tablet: 2, desktop: 3),
            children: [for (final course in courses) _CourseCard(course)],
          );
        }),
        const _CounselingBanner(),
      ],
    );
  }
}

class _Header extends GetView<CoursesController> {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        const AppBadge('ACADEMIC & SKILL TRACKS', icon: Symbols.school, wide: true),
        Text(
          'Our Courses & Visa Pathways',
          style: isDesktop ? AppText.headlineLg : AppText.displayLgMobile,
        ),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 635.w), // max-w-prose (65ch)
          child: Text(AppData.coursesText, style: AppText.bodyLg),
        ),
      ],
    );
    final count = Text('${controller.courses.length} ACTIVE PROGRAMS', style: AppText.mono);

    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 24.h,
        children: [
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 16.w,
              children: [
                Expanded(child: info),
                count,
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.h,
              children: [info, count],
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GlassDivider(),
              SizedBox(height: 8.h),
              Obx(
                () => Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (final category in AppData.categories.entries)
                      OptionPill(
                        label: category.value,
                        selected: controller.category.value == category.key,
                        onTap: () => controller.selectCategory(category.key),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard(this.course);

  final Course course;

  @override
  Widget build(BuildContext context) {
    final meta = AppText.mono.copyWith(color: AppColors.textBody);
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.h,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8.w,
                children: [
                  IconTile(course.icon),
                  Flexible(
                    child: AppBadge(
                      course.badge,
                      color: course.badgeIsDark ? AppColors.text : AppColors.primary,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4.h,
                children: [
                  Text(course.title, style: AppText.titleLg),
                  Text(course.description, style: AppText.bodyMd),
                ],
              ),
              Wrap(
                spacing: 16.w,
                runSpacing: 4.h,
                children: [
                  Text(course.duration, style: meta),
                  Text('·', style: meta),
                  Text(course.mode, style: meta),
                ],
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
                    child: TextLink(
                      'Enroll Online',
                      icon: Symbols.arrow_forward,
                      onTap: () => Get.toNamed(
                        course.details != null ? Routes.courseById(course.id) : Routes.contact,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      course.note,
                      textAlign: TextAlign.end,
                      style: AppText.labelSm.copyWith(color: AppColors.textBody),
                    ),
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

class _EmptyCard extends StatelessWidget {
  const _EmptyCard();

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Text(AppData.emptyTitle, style: AppText.titleLg),
          Text(AppData.emptyText, style: AppText.bodyMd),
        ],
      ),
    );
  }
}

class _CounselingBanner extends StatelessWidget {
  const _CounselingBanner();

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        Text(AppData.counselingTitle, style: AppText.headlineMd),
        Text(AppData.counselingText, style: AppText.bodyMd),
      ],
    );
    final button = AppButton(
      label: 'Book Free Counseling',
      onTap: () => Get.toNamed(Routes.contact),
    );

    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Responsive.isMobile(context)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24.h,
              children: [text, button],
            )
          : Row(
              spacing: 24.w,
              children: [
                Expanded(child: text),
                button,
              ],
            ),
    );
  }
}
