import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_text.dart';
import '../../core/responsive.dart';
import '../../data/app_data.dart';
import '../../widgets/app_button.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/photo_frame.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/site_shell.dart';
import '../../widgets/small_widgets.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return SiteShell(
      active: 'About Us',
      anchors: const {'contact': 2},
      children: [
        ResponsiveGrid(
          columns: isDesktop ? 2 : 1,
          children: const [
            _HeroCard(),
            PhotoFrame(
              asset: 'assets/images/campus.jpg',
              alt: 'Modern South Korean university campus in Seoul with international students',
              minPhotoHeight: 420,
              caption: 'Partner University Campuses in Seoul & Busan',
              code: 'D-2 · D-4 PATHWAYS',
            ),
          ],
        ),
        ResponsiveGrid(
          columns: isDesktop ? 4 : 2,
          children: [
            for (final stat in AppData.aboutStats) _StatCard(stat.value, stat.label, stat.note),
          ],
        ),
        ResponsiveGrid(
          columns: isDesktop ? 2 : 1,
          children: [
            _InfoCard(
              icon: Symbols.handshake,
              title: 'Bangladesh–Korea Cultural Interface',
              body: [Text(AppData.cultureText, style: AppText.bodyMd)],
              footer: Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [for (final tag in AppData.hashtags) AppBadge(tag)],
              ),
            ),
            _InfoCard(
              icon: Symbols.location_on,
              title: 'Official Dhaka Center & Hotline',
              body: [
                Text(AppData.address, style: AppText.bodyMd),
                Text('Hotline & WhatsApp: ${AppData.phone}', style: AppText.mono),
              ],
              footer: Align(
                alignment: Alignment.centerLeft,
                child: AppButton(
                  label: 'Call ${AppData.phone}',
                  leading: Symbols.call,
                  onTap: () => launchUrl(Uri.parse('tel:${AppData.phone}')),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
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
              const AppBadge('BRAND IDENTITY & VISION', icon: Symbols.public, wide: true),
              Text(
                AppData.aboutTitle,
                style: Responsive.isDesktop(context) ? AppText.headlineLg : AppText.displayLgMobile,
              ),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 635.w), // max-w-prose (65ch)
                child: Text(AppData.aboutText, style: AppText.bodyLg),
              ),
            ],
          ),
          Wrap(
            spacing: 16.w,
            runSpacing: 16.h,
            children: [
              AppButton(label: 'Explore Courses', onTap: () => Get.toNamed(Routes.courses)),
              AppButton(
                label: 'Visit Dhaka Office',
                primary: false,
                onTap: () => SiteShell.scrollTo(context, 'contact'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(this.value, this.label, this.note);

  final String value;
  final String label;
  final String note;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Text(value, style: AppText.headlineLg.copyWith(color: AppColors.primary)),
          Text(label, style: AppText.labelLg),
          Text(note, style: AppText.bodyMd),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.footer,
  });

  final IconData icon;
  final String title;
  final List<Widget> body;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              IconTile(icon),
              Text(title, style: AppText.headlineMd),
              ...body,
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GlassDivider(),
              SizedBox(height: 8.h),
              footer,
            ],
          ),
        ],
      ),
    );
  }
}
