import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/app_colors.dart';
import '../../core/app_text.dart';
import '../../data/app_data.dart';
import '../../data/models.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/small_widgets.dart';

/// "Our Learning Methods": header with two arrow buttons and a horizontal card track.
/// Stateful only to own and dispose the ScrollController.
class MethodsSection extends StatefulWidget {
  const MethodsSection({super.key});

  @override
  State<MethodsSection> createState() => _MethodsSectionState();
}

class _MethodsSectionState extends State<MethodsSection> {
  final _scroll = ScrollController();

  void _move(double by) {
    if (!_scroll.hasClients) return;
    final target = (_scroll.offset + by).clamp(0.0, _scroll.position.maxScrollExtent);
    _scroll.animateTo(target, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 24.h,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: 16.w,
          runSpacing: 16.h,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4.h,
              children: [
                const AppBadge('NEW TEACHING ARCHITECTURE', icon: Symbols.auto_awesome, wide: true),
                Text('Our Learning Methods', style: AppText.headlineMd),
                Text(AppData.methodsText, style: AppText.bodyMd),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4.w,
              children: [
                _ArrowButton(
                  icon: Symbols.chevron_left,
                  label: 'Scroll learning methods left',
                  onTap: () => _move(-340.w),
                ),
                _ArrowButton(
                  icon: Symbols.chevron_right,
                  label: 'Scroll learning methods right',
                  onTap: () => _move(340.w),
                ),
              ],
            ),
          ],
        ),
        ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.hardEdge,
            padding: EdgeInsets.only(bottom: 8.h),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 24.w,
                children: [
                  for (final (i, item) in AppData.methods.indexed)
                    SizedBox(
                      width: 320.w,
                      child: _MethodCard(item: item, number: i + 1),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GlassBox(
        radius: 999,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            hoverColor: AppColors.surface,
            child: SizedBox.square(
              dimension: 40.r,
              child: Icon(icon, size: 18.sp, color: AppColors.text),
            ),
          ),
        ),
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  const _MethodCard({required this.item, required this.number});

  final InfoItem item;
  final int number;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8.w,
                children: [
                  IconTile(item.icon),
                  Text('METHOD ${number.toString().padLeft(2, '0')}', style: AppText.mono),
                ],
              ),
              Text(item.title, style: AppText.titleLg),
              Text(item.description, style: AppText.bodyMd),
            ],
          ),
          AppBadge(item.tag),
        ],
      ),
    );
  }
}
