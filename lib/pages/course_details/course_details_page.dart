import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../controllers/checkout_controller.dart';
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

class CourseDetailsPage extends GetView<CoursesController> {
  const CourseDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final course = controller.byId(Get.parameters['id']);
    final details = course.details!;
    return SiteShell(
      active: 'Our Courses',
      gap: 24,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: BackPill('Back to Our Courses', onTap: () => Get.toNamed(Routes.courses)),
        ),
        ResponsiveGrid(
          columns: Responsive.isDesktop(context) ? 2 : 1,
          flex: const [699, 493],
          stretch: false,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 24.h,
              children: [
                _Overview(course: course, details: details),
                _Curriculum(details.modules),
              ],
            ),
            _Purchase(details),
          ],
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children, this.spacing = 16});

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.card,
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: spacing.h,
        children: children,
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.course, required this.details});

  final Course course;
  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            AppBadge(details.batch, icon: Symbols.psychology, wide: true),
            const AppBadge.success('D-2 / D-4 Eligible', icon: Symbols.verified),
          ],
        ),
        Text(
          course.title,
          style: Responsive.isDesktop(context) ? AppText.headlineLg : AppText.displayLgMobile,
        ),
        Text(details.summary, style: AppText.bodyLg),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const GlassDivider(),
            SizedBox(height: 16.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.w,
              children: [
                for (final (i, fact) in details.facts.indexed)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4.h,
                      children: [
                        Text(
                          fact.value,
                          style: AppText.titleLg.copyWith(
                            color: i == details.facts.length - 1
                                ? AppColors.primary
                                : AppColors.text,
                          ),
                        ),
                        Text(fact.label, style: AppText.bodyMd),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _Curriculum extends StatelessWidget {
  const _Curriculum(this.modules);

  final List<CourseModule> modules;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 16.w,
          children: [
            Flexible(child: Text('Course Curriculum', style: AppText.headlineMd)),
            Text('${modules.length} CORE MODULES', style: AppText.mono),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [
            for (final (i, module) in modules.indexed) _ModuleRow(number: i + 1, module: module),
          ],
        ),
      ],
    );
  }
}

class _ModuleRow extends StatelessWidget {
  const _ModuleRow({required this.number, required this.module});

  final int number;
  final CourseModule module;

  @override
  Widget build(BuildContext context) {
    final wide = Responsive.isAtLeast(context, Responsive.sm);
    final weeks = Text(module.weeks, style: AppText.mono.copyWith(color: AppColors.textBody));
    return GlassBox(
      style: GlassStyle.pill,
      radius: 24,
      padding: EdgeInsets.all(16.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.w,
        children: [
          Container(
            width: 36.r,
            height: 36.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.iceBlue,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Text(number.toString().padLeft(2, '0'), style: AppText.mono),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(module.title, style: AppText.titleMd),
                Text(module.description, style: AppText.bodyMd),
                if (!wide) ...[SizedBox(height: 4.h), weeks],
              ],
            ),
          ),
          if (wide) weeks,
        ],
      ),
    );
  }
}

class _Purchase extends StatelessWidget {
  const _Purchase(this.details);

  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    final checkout = Get.find<CheckoutController>();
    return _Card(
      spacing: 24,
      children: [
        Container(
          padding: EdgeInsets.only(bottom: 16.h),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.line)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 16.w,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4.h,
                  children: [
                    Text(
                      'PROGRAM TUITION',
                      style: AppText.labelSm.copyWith(color: AppColors.primary),
                    ),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: 8.w,
                      children: [
                        Text(details.price, style: AppText.headlineLg),
                        Padding(
                          padding: EdgeInsets.only(bottom: 6.h), // sits on the price baseline
                          child: Text(details.priceNote, style: AppText.bodyMd),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const AppBadge('Installment Ready'),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [
            Text('Select Mobile Banking Method', style: AppText.labelLg),
            const WalletPicker(),
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: GlassBox(
                style: GlassStyle.pill,
                radius: 24,
                padding: EdgeInsets.all(16.r),
                child: Row(
                  spacing: 8.w,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => Text(
                              'KREC Merchant (${checkout.wallet.value})',
                              style: AppText.labelSm.copyWith(color: AppColors.textBody),
                            ),
                          ),
                          Text(AppData.phone, style: AppText.mono),
                        ],
                      ),
                    ),
                    Icon(Symbols.account_balance_wallet, size: 18.sp, color: AppColors.primary),
                  ],
                ),
              ),
            ),
          ],
        ),
        Column(
          spacing: 8.h,
          children: [
            for (final benefit in details.benefits)
              Row(
                spacing: 8.w,
                children: [
                  Icon(Symbols.check_circle, size: 16.sp, color: AppColors.success),
                  Expanded(child: Text(benefit, style: AppText.bodyMd)),
                ],
              ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [
            const GlassDivider(),
            AppButton(
              label: 'Purchase Course via Mobile Banking',
              leading: Symbols.shopping_bag,
              glow: true,
              expand: true,
              onTap: () => Get.toNamed(Routes.login),
            ),
            AppButton(
              label: 'Book Free Counseling First',
              primary: false,
              expand: true,
              onTap: () => Get.toNamed(Routes.contact),
            ),
          ],
        ),
      ],
    );
  }
}
