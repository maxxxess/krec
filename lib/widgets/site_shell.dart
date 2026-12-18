import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_colors.dart';
import '../core/app_routes.dart';
import '../core/app_text.dart';
import '../core/responsive.dart';
import '../data/app_data.dart';
import 'app_button.dart';
import 'canvas_background.dart';
import 'glass_box.dart';
import 'glass_field.dart';

const _navItems = {
  'Home': Routes.home,
  'Our Courses': Routes.courses,
  'Visa & Study': Routes.visa,
  'About Us': Routes.about,
  'Student Portal': Routes.portal,
};

/// Background + navbar + scrolling content + footer of every public page.
///
/// [children] are the page sections. [anchors] maps a section name to its index in
/// [children], so '/about?section=contact' opens the page and scrolls to it.
class SiteShell extends StatefulWidget {
  const SiteShell({
    super.key,
    required this.active,
    required this.children,
    this.anchors = const {},
    this.gap = 48,
    this.showWave = false,
  });

  final String active; // active nav label, e.g. 'Home'
  final List<Widget> children;
  final Map<String, int> anchors;
  final double gap;
  final bool showWave;

  /// Scrolls to a section of the page that is already open.
  static void scrollTo(BuildContext context, String section) =>
      context.findAncestorStateOfType<_SiteShellState>()?._scrollTo(section);

  @override
  State<SiteShell> createState() => _SiteShellState();
}

class _SiteShellState extends State<SiteShell> {
  final _menuOpen = false.obs;
  late final Map<int, GlobalKey> _keys = {
    for (final index in widget.anchors.values) index: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    final section = Get.parameters['section'];
    if (section != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollTo(section));
    }
  }

  void _scrollTo(String section) {
    final target = _keys[widget.anchors[section]]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sections = [
      for (var i = 0; i < widget.children.length; i++)
        KeyedSubtree(key: _keys[i], child: widget.children[i]),
    ];

    return Scaffold(
      body: SelectionArea(
        child: BackdropGroup(
          child: SingleChildScrollView(
            child: CanvasBackground(
              showWave: widget.showWave,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, // footer stays at the bottom
                  children: [
                    PageWidth(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 24.h),
                          _NavBar(active: widget.active, menuOpen: _menuOpen),
                          SizedBox(height: 32.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: widget.gap.h,
                            children: sections,
                          ),
                          SizedBox(height: 32.h),
                        ],
                      ),
                    ),
                    PageWidth(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 24.h),
                        child: const _Footer(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Centred content: max 1280px wide with 32px side margin (max-w-7xl px-page-margin).
class PageWidth extends StatelessWidget {
  const PageWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1280),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: child,
        ),
      ),
    );
  }
}

/// Round logo + KREC + a small second line. Also used on the Login and Portal pages.
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.subtitle = 'Residency & Education',
    this.subtitleColor = AppColors.textBody,
    this.size = 40,
    this.lineGap = 0,
  });

  final String subtitle;
  final Color subtitleColor;
  final double size;
  final double lineGap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(Routes.home),
      hoverColor: Colors.transparent,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8.w,
        children: [
          BrandLogo(size: size),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: lineGap.h,
              children: [
                Text('KREC', style: AppText.titleMd.copyWith(height: 1)),
                Text(subtitle, style: AppText.labelSm.copyWith(height: 1, color: subtitleColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.line),
      ),
      child: Image.asset(
        'assets/images/logo.jpg',
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        semanticLabel: 'KREC logo',
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.active, required this.menuOpen});

  final String active;
  final RxBool menuOpen;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);
    // From 1024 to 1179px the links and the search bar do not fit in one row together.
    final showSearch = !isMobile && (!isDesktop || Responsive.isAtLeast(context, 1180));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassBox(
          frost: true,
          radius: 999,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 16.w,
            children: [
              const Flexible(child: BrandMark()),
              if (isDesktop)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 24.w,
                  children: [
                    for (final item in _navItems.entries)
                      _NavLink(label: item.key, route: item.value, active: item.key == active),
                  ],
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8.w,
                children: [
                  if (showSearch)
                    SizedBox(
                      width: 256.w,
                      child: const AppSearchBar(hint: 'Search courses, visa status...'),
                    ),
                  if (!isMobile)
                    AppButton(
                      label: 'Access Portal',
                      primary: false,
                      paddingX: 16,
                      onTap: () => Get.toNamed(Routes.login),
                    ),
                  if (!isDesktop)
                    Obx(
                      () => IconButton(
                        tooltip: 'Menu',
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints.tightFor(width: 40.r, height: 40.r),
                        style: IconButton.styleFrom(
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: menuOpen.toggle,
                        icon: Icon(
                          menuOpen.value ? Symbols.close : Symbols.menu,
                          size: 24.sp,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        if (!isDesktop)
          Obx(
            () => menuOpen.value
                ? Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: _MobileMenu(active: active, showPortalButton: isMobile),
                  )
                : const SizedBox.shrink(),
          ),
      ],
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.route, required this.active});

  final String label;
  final String route;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: InkWell(
        onTap: () => Get.toNamed(route),
        hoverColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.only(bottom: 2.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 2, color: active ? AppColors.primary : Colors.transparent),
            ),
          ),
          child: SelectionContainer.disabled(
            child: Text(
              label,
              style: AppText.labelLg.copyWith(
                color: active ? AppColors.primary : AppColors.textBody,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Opens under the navbar on phones and tablets.
class _MobileMenu extends StatelessWidget {
  const _MobileMenu({required this.active, required this.showPortalButton});

  final String active;
  final bool showPortalButton;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.h,
        children: [
          for (final item in _navItems.entries)
            _NavLink(label: item.key, route: item.value, active: item.key == active),
          if (showPortalButton)
            AppButton(
              label: 'Access Portal',
              primary: false,
              expand: true,
              onTap: () => Get.toNamed(Routes.login),
            ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final brand = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8.w,
      children: [
        const BrandLogo(size: 32),
        Flexible(child: Text(AppData.brand, style: AppText.labelLg)),
      ],
    );
    final contact = Wrap(
      spacing: 24.w,
      runSpacing: 24.h,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text('Hotline & WhatsApp: ${AppData.phone}', style: AppText.mono),
        Text(AppData.address, style: AppText.bodyMd),
      ],
    );

    return GlassBox(
      frost: true,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Responsive.isMobile(context)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.h,
              children: [brand, contact],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16.w,
              children: [
                Flexible(child: brand),
                Flexible(flex: 2, child: contact),
              ],
            ),
    );
  }
}
