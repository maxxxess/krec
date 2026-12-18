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
import '../../widgets/canvas_background.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/glass_field.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/small_widgets.dart';
import 'portal_sidebar.dart';

void _comingSoon() => Get.snackbar('Coming soon', 'This feature is not available yet.');

/// Student Portal dashboard. Stateful only to keep the card keys the sidebar scrolls to.
class PortalPage extends StatefulWidget {
  const PortalPage({super.key});

  @override
  State<PortalPage> createState() => _PortalPageState();
}

class _PortalPageState extends State<PortalPage> {
  final _cards = {
    for (final name in ['visa', 'schedule', 'ai']) name: GlobalKey(),
  };

  void _scrollTo(String section) {
    final target = _cards[section]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).height;
    final isDesktop = Responsive.isDesktop(context);
    final sidebar = PortalSidebar(onSection: _scrollTo);
    final content = _Content(cards: _cards);

    return Scaffold(
      body: SelectionArea(
        child: BackdropGroup(
          child: SingleChildScrollView(
            child: CanvasBackground(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: screen),
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1280),
                    child: Padding(
                      padding: EdgeInsets.all(24.r),
                      child: isDesktop
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 24.w,
                              children: [
                                SizedBox(
                                  width: 256.w,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(minHeight: screen - 48.h),
                                    child: sidebar,
                                  ),
                                ),
                                Expanded(child: content),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: 24.h,
                              children: [sidebar, content],
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.cards});

  final Map<String, GlobalKey> cards;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 24.h,
      children: [
        const _HeaderBar(),
        const _Welcome(),
        ResponsiveGrid(
          columns: Responsive.isDesktop(context) ? 2 : 1,
          children: [
            const _ProgressCard(),
            KeyedSubtree(key: cards['visa'], child: const _VisaCard()),
            KeyedSubtree(key: cards['schedule'], child: const _ScheduleCard()),
            KeyedSubtree(key: cards['ai'], child: const _AssistantCard()),
          ],
        ),
      ],
    );
  }
}

class _HeaderBar extends StatelessWidget {
  const _HeaderBar();

  @override
  Widget build(BuildContext context) {
    final wide = Responsive.isAtLeast(context, Responsive.sm);
    const search = AppSearchBar(
      hint: 'Search courses, visa status, AI assistance...',
      showFilterIcon: false,
    );
    final profile = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 16.w,
      children: [
        const Flexible(
          child: AppBadge(
            'AI Assistant · Online',
            icon: Symbols.smart_toy,
            iconColor: AppColors.success,
            color: AppColors.text,
            wide: true,
          ),
        ),
        Container(
          width: 36.r,
          height: 36.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.iceBlue,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.line),
          ),
          child: Text('TA', style: AppText.labelLg.copyWith(color: AppColors.primary)),
        ),
        if (wide)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4.h,
            children: [
              Text('Tasnim Ahmed', style: AppText.labelLg.copyWith(height: 1)),
              Text(
                'KREC-2026-0412',
                style: AppText.mono.copyWith(color: AppColors.textBody, height: 1),
              ),
            ],
          ),
      ],
    );

    return GlassBox(
      frost: true,
      radius: 999,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: wide
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16.w,
              children: [
                Flexible(
                  child: SizedBox(width: 320.w, child: search),
                ),
                Flexible(child: profile),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.h,
              children: [search, profile],
            ),
    );
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome back, Tasnim', style: AppText.headlineLg),
        Text(AppData.welcomeText, style: AppText.bodyMd),
      ],
    );
    final button = AppButton(
      label: 'Browse More Courses',
      leading: Symbols.add,
      primary: false,
      paddingX: 16,
      textColor: AppColors.primary,
      onTap: () => Get.toNamed(Routes.courses),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Responsive.isAtLeast(context, Responsive.sm)
          ? Row(
              spacing: 8.w,
              children: [
                Expanded(child: text),
                button,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.h,
              children: [text, button],
            ),
    );
  }
}

/// Portal card: glass, top block and an optional footer under a divider.
class _PortalCard extends StatelessWidget {
  const _PortalCard({required this.children, this.footer, this.spacing = 16});

  final List<Widget> children;
  final Widget? footer;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.portalCard,
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: spacing.h,
            children: children,
          ),
          if (footer != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const GlassDivider(),
                SizedBox(height: 8.h),
                footer!,
              ],
            ),
        ],
      ),
    );
  }
}

class _LabeledLine extends StatelessWidget {
  const _LabeledLine(this.label, this.text);

  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: AppText.bodyMd.copyWith(color: AppColors.text, fontWeight: FontWeight.w700),
          ),
          TextSpan(text: text),
        ],
      ),
      style: AppText.bodyMd,
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard();

  @override
  Widget build(BuildContext context) {
    const progress = 0.82;
    return _PortalCard(
      footer: Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: [
          AppButton(
            label: 'Continue Learning',
            glow: true,
            paddingX: 16,
            paddingY: 4,
            onTap: () => Get.toNamed(Routes.courseById('ict-ai-mentor')),
          ),
          AppButton(
            label: 'Download Guide',
            primary: false,
            paddingX: 16,
            paddingY: 4,
            onTap: _comingSoon,
          ),
        ],
      ),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8.w,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.h,
                children: [
                  const AppBadge('ACTIVE MODULE'),
                  Text(AppData.courses.first.title, style: AppText.titleLg),
                ],
              ),
            ),
            Text(
              '${(progress * 100).round()}%',
              style: AppText.titleLg.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        Container(
          height: 10.h,
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: AppColors.iceBlue,
            borderRadius: BorderRadius.circular(999),
          ),
          child: FractionallySizedBox(
            widthFactor: progress,
            heightFactor: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4.h,
          children: const [
            _LabeledLine('Current Unit:', AppData.currentUnit),
            _LabeledLine('Next Session:', AppData.nextSession),
          ],
        ),
      ],
    );
  }
}

class _VisaCard extends StatelessWidget {
  const _VisaCard();

  @override
  Widget build(BuildContext context) {
    return _PortalCard(
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16.w,
        children: [
          Flexible(
            child: Text(
              'Validity: 24 Months',
              style: AppText.mono.copyWith(color: AppColors.textBody),
            ),
          ),
          Flexible(child: TextLink('Contact Advisor →', onTap: () => Get.toNamed(Routes.contact))),
        ],
      ),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8.w,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4.h,
                children: [
                  Text('South Korea D-2 / D-4 Visa Tracker', style: AppText.titleLg),
                  Text('Live milestone status with KREC advisory', style: AppText.bodyMd),
                ],
              ),
            ),
            const AppBadge.success('Approved', icon: Symbols.check_circle),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: ResponsiveGrid(
            columns: Responsive.isAtLeast(context, Responsive.sm) ? 4 : 2,
            gap: 8,
            children: [
              for (final (i, step) in AppData.visaSteps.indexed)
                _VisaStep(step, done: i == AppData.visaSteps.length - 1),
            ],
          ),
        ),
      ],
    );
  }
}

class _VisaStep extends StatelessWidget {
  const _VisaStep(this.label, {required this.done});

  final String label;
  final bool done; // last step: green "verified" icon

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.pill,
      radius: 24,
      padding: EdgeInsets.all(8.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Icon(
            done ? Symbols.verified : Symbols.check_circle,
            size: 18.sp,
            color: done ? AppColors.success : AppColors.primary,
          ),
          Text(label, style: AppText.labelSm),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard();

  @override
  Widget build(BuildContext context) {
    return _PortalCard(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8.w,
          children: [
            Flexible(child: Text('Upcoming Student Schedule', style: AppText.titleLg)),
            Text('TODAY', style: AppText.mono),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.h,
          children: [
            for (final item in AppData.schedule)
              GlassBox(
                style: GlassStyle.pill,
                radius: 24,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 16.w,
                  children: [
                    Expanded(child: Text(item.title, style: AppText.labelLg)),
                    Text(item.time, style: AppText.mono),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _AssistantCard extends StatelessWidget {
  const _AssistantCard();

  @override
  Widget build(BuildContext context) {
    return _PortalCard(
      spacing: 8,
      footer: Align(
        alignment: Alignment.centerLeft,
        child: AppButton(label: 'Open AI Tutor', glow: true, onTap: _comingSoon),
      ),
      children: [
        const Align(alignment: Alignment.centerLeft, child: IconTile(Symbols.smart_toy)),
        Text('AI Assistant & Hotline', style: AppText.titleLg),
        Text(AppData.aiAssistantText, style: AppText.bodyMd),
        Text('Hotline & WhatsApp: ${AppData.phone}', style: AppText.mono),
      ],
    );
  }
}
