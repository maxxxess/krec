import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_text.dart';
import '../../core/responsive.dart';
import '../../data/app_data.dart';
import '../../widgets/app_button.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/small_widgets.dart';

/// "Learn to Earn" mission card with the AI Mentor chat preview.
class LearnToEarnSection extends StatelessWidget {
  const LearnToEarnSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Responsive.isDesktop(context)
          ? Row(
              spacing: 32.w,
              children: const [
                Expanded(flex: 659, child: _Mission()), // 7 / 12 grid columns
                Expanded(flex: 461, child: _MentorChat()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 32.h,
              children: const [_Mission(), _MentorChat()],
            ),
    );
  }
}

class _Mission extends StatelessWidget {
  const _Mission();

  @override
  Widget build(BuildContext context) {
    final title = Responsive.isDesktop(context) ? AppText.headlineLg : AppText.headlineLgMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16.h,
      children: [
        const AppBadge(
          "BANGLADESH'S NEW-BORN AI-POWERED TECH BRAND",
          icon: Symbols.bolt,
          wide: true,
        ),
        Text(AppData.earnTitle, style: title),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 635.w), // max-w-prose (65ch)
          child: Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: AppData.earnTextStart),
                TextSpan(
                  text: AppData.earnTextBold,
                  style: AppText.bodyLg.copyWith(fontWeight: FontWeight.w700),
                ),
                const TextSpan(text: AppData.earnTextEnd),
              ],
            ),
            style: AppText.bodyLg,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: ResponsiveGrid(
            columns: Responsive.isAtLeast(context, Responsive.sm) ? 3 : 1,
            gap: 8,
            children: [
              for (final (i, step) in AppData.earnSteps.indexed)
                GlassBox(
                  style: GlassStyle.pill,
                  radius: 24,
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4.h,
                    children: [
                      Text('STEP 0${i + 1}', style: AppText.mono),
                      Text(step.value, style: AppText.titleMd),
                      Text(step.label, style: AppText.bodyMd),
                    ],
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: Wrap(
            spacing: 16.w,
            runSpacing: 16.h,
            children: [
              AppButton(
                label: 'Start Learning to Earn',
                trailing: Symbols.arrow_forward,
                onTap: () => Get.toNamed(Routes.courses),
              ),
              AppButton(
                label: 'Preview AI Mentor',
                primary: false,
                onTap: () => Get.toNamed(Routes.portal),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MentorChat extends StatelessWidget {
  const _MentorChat();

  @override
  Widget build(BuildContext context) {
    const line = BorderSide(color: AppColors.line);
    return GlassBox(
      style: GlassStyle.pill,
      radius: 28,
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16.h,
        children: [
          Container(
            padding: EdgeInsets.only(bottom: 8.h),
            decoration: const BoxDecoration(border: Border(bottom: line)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8.w,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8.w,
                    children: [
                      Container(
                        width: 36.r,
                        height: 36.r,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColors.iceBlue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Symbols.smart_toy, size: 18.sp, color: AppColors.primary),
                      ),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('KREC AI Mentor', style: AppText.titleMd.copyWith(height: 1)),
                            Text(
                              '● Active After-Class Mode',
                              style: AppText.labelSm.copyWith(color: AppColors.success),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Text('ICT & IT', style: AppText.mono),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8.h,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 320.w),
                  child: _Message(
                    author: 'Student · 21:40',
                    authorColor: AppColors.textBody,
                    child: Text(
                      AppData.chatQuestion,
                      style: AppText.bodyMd.copyWith(color: AppColors.text),
                    ),
                  ),
                ),
              ),
              Container(
                foregroundDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24.r),
                  border: const Border(
                    left: BorderSide(color: AppColors.primary, width: 2),
                    top: BorderSide(color: AppColors.primary, width: GlassBox.border),
                    right: BorderSide(color: AppColors.primary, width: GlassBox.border),
                    bottom: BorderSide(color: AppColors.primary, width: GlassBox.border),
                  ),
                ),
                child: _Message(
                  author: 'KREC AI Mentor · Instant Reply',
                  authorColor: AppColors.primary,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(text: AppData.chatAnswerStart),
                        TextSpan(text: AppData.chatAnswerCode, style: AppText.mono),
                        const TextSpan(text: AppData.chatAnswerEnd),
                      ],
                    ),
                    style: AppText.bodyMd,
                  ),
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.only(top: 8.h),
            decoration: const BoxDecoration(border: Border(top: line)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16.w,
              children: [
                Flexible(child: Text('Earning Readiness', style: AppText.bodyMd)),
                Flexible(child: Text('86% · Client Ready', style: AppText.mono)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.author, required this.authorColor, required this.child});

  final String author;
  final Color authorColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      radius: 24,
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Text(author, style: AppText.labelSm.copyWith(color: authorColor)),
          child,
        ],
      ),
    );
  }
}
