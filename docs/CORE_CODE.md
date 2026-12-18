# Core code

Create each file below exactly at the path in its heading. These files hold everything the pages share, so the pages stay short.

Read `docs/DOCUMENTATION.md` first. The pages themselves are described there in section 6.

## Quick guide

| Widget | Use it for |
|---|---|
| `SiteShell` | Frame of every public page: background, navbar, footer, scrolling |
| `PageWidth`, `BrandMark` | Same page width and logo on Login and Portal |
| `GlassBox` | Every glass card, box and pill |
| `AppButton` | Every button: `primary`, glass, `expand`, `glow` |
| `AppBadge`, `IconTile`, `TextLink`, `GlassDivider` | Small repeated parts |
| `GlassField`, `AppSearchBar` | Text inputs |
| `OptionPill`, `WalletPicker` | Filters, tabs, wallets |
| `ResponsiveGrid` | Columns of equal height cards |
| `PhotoFrame` | Hero photos |

---

## `lib/main.dart`

```dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:get/get.dart';

import 'core/app_colors.dart';
import 'core/app_routes.dart';
import 'core/responsive.dart';

void main() {
  usePathUrlStrategy(); // clean urls: /courses instead of /#/courses
  runApp(const KrecApp());
}

class KrecApp extends StatelessWidget {
  const KrecApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Responsive.designSize(MediaQuery.sizeOf(context)),
      minTextAdapt: true,
      builder: (_, _) => GetMaterialApp(
        title: 'KREC | Korea Residency and Education Center',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'RadioCanadaBig',
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            surface: AppColors.surface,
          ),
          scaffoldBackgroundColor: AppColors.surface,
          splashFactory: NoSplash.splashFactory,
        ),
        // Lets desktop users drag the Learning Methods slider with a mouse.
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
            PointerDeviceKind.trackpad,
          },
        ),
        initialRoute: Routes.home,
        getPages: AppPages.pages,
        unknownRoute: AppPages.pages.first,
        initialBinding: AppBinding(),
        defaultTransition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 280),
      ),
    );
  }
}
```

---

## `lib/core/app_colors.dart`

```dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const primary = Color(0xFF0A58CA);
  static const royalBlue = Color(0xFF1D4ED8); // primary hover
  static const skyCyan = Color(0xFF0EA5E9); // badge icons
  static const iceBlue = Color(0xFFE0F2FE); // icon tiles, progress track
  static const skyMist = Color(0xFFBAE6FD); // background waves

  static const surface = Color(0xFFFFFFFF);
  static const frosted = Color(0xFFF1F5F9);

  static const onPrimary = Color(0xFFFFFFFF);
  static const text = Color(0xFF0F172A); // HTML: on-surface
  static const textBody = Color(0xFF1E293B); // HTML: on-surface-variant
  static const muted = Color(0xFF565E74); // placeholders

  static const line = Color(0xFFE2E8F0); // HTML: outline-variant

  static const success = Color(0xFF15803D);
  static const successBg = Color(0xFFDCFCE7);
  static const successText = Color(0xFF14532D);
}
```

---

## `lib/core/app_text.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

/// One getter for each text token of the design. Change colour with
/// `AppText.bodyMd.copyWith(color: ...)`. Never write a raw TextStyle in a page.
class AppText {
  AppText._();

  static TextStyle _style(
    String family,
    double size,
    double line,
    FontWeight weight, {
    double spacing = 0,
    Color color = AppColors.text,
  }) {
    return TextStyle(
      fontFamily: family,
      // AfacadFlux has the arrow and dot glyphs, NotoSansBengali has the taka sign.
      fontFamilyFallback: const ['AfacadFlux', 'NotoSansBengali'],
      fontSize: size.sp,
      height: line / size,
      leadingDistribution: TextLeadingDistribution.even, // same as CSS
      fontWeight: weight,
      letterSpacing: spacing,
      color: color,
      decoration: TextDecoration.none,
    );
  }

  static const _head = 'AfacadFlux';
  static const _body = 'RadioCanadaBig';
  static const _mono = 'RedHatMono';

  // Headings
  static TextStyle get displayLg => _style(_head, 48, 54, FontWeight.w700, spacing: -0.75);
  static TextStyle get displayLgMobile => _style(_head, 32, 38, FontWeight.w700, spacing: -0.5);
  static TextStyle get headlineLg => _style(_head, 36, 44, FontWeight.w700, spacing: -0.5);
  static TextStyle get headlineLgMobile => _style(_head, 26, 32, FontWeight.w700, spacing: -0.25);
  static TextStyle get headlineMd => _style(_head, 28, 34, FontWeight.w600, spacing: -0.25);
  static TextStyle get titleLg => _style(_head, 22, 28, FontWeight.w600);
  static TextStyle get titleMd => _style(_head, 18, 24, FontWeight.w600);

  // Body
  static TextStyle get bodyLg => _style(_body, 16, 26, FontWeight.w400, color: AppColors.textBody);
  static TextStyle get bodyMd => _style(_body, 14, 22, FontWeight.w400, color: AppColors.textBody);

  // Labels: buttons, links, badges, form labels
  static TextStyle get labelLg => _style(_body, 14, 20, FontWeight.w600, spacing: 0.1);
  static TextStyle get labelSm => _style(_body, 12, 16, FontWeight.w600, spacing: 0.2);

  // Codes, phone numbers, times
  static TextStyle get mono => _style(_mono, 13, 18, FontWeight.w500, color: AppColors.primary);
}
```

---

## `lib/core/responsive.dart`

```dart
import 'package:flutter/widgets.dart';

/// Same breakpoints as the HTML design (Tailwind sm / md / lg).
class Responsive {
  Responsive._();

  static const double sm = 640;
  static const double md = 768;
  static const double lg = 1024;

  static double _width(BuildContext context) => MediaQuery.sizeOf(context).width;

  static bool isMobile(BuildContext context) => _width(context) < md;
  static bool isDesktop(BuildContext context) => _width(context) >= lg;
  static bool isAtLeast(BuildContext context, double breakpoint) => _width(context) >= breakpoint;

  /// Picks a value for the current screen. Tablet falls back to mobile.
  static T value<T>(BuildContext context, {required T mobile, T? tablet, required T desktop}) {
    if (isDesktop(context)) return desktop;
    if (!isMobile(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Design size for ScreenUtil.
  /// From 390px up the scale is exactly 1, so 16.w is 16px like in the HTML.
  /// Phones smaller than 390px scale everything down a little so nothing overflows.
  static Size designSize(Size screen) {
    if (screen.isEmpty) return const Size(390, 844);
    final scale = (screen.width / 390).clamp(0.8, 1.0);
    return Size(screen.width / scale, screen.height / scale);
  }
}
```

---

## `lib/core/app_routes.dart`

```dart
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/checkout_controller.dart';
import '../controllers/courses_controller.dart';
import '../pages/about/about_page.dart';
import '../pages/auth/auth_page.dart';
import '../pages/course_details/course_details_page.dart';
import '../pages/courses/courses_page.dart';
import '../pages/home/home_page.dart';
import '../pages/portal/portal_page.dart';

class Routes {
  Routes._();

  static const home = '/';
  static const courses = '/courses';
  static const courseDetails = '/courses/:id';
  static const about = '/about';
  static const login = '/login';
  static const portal = '/portal';

  // Links that open a page and scroll to one section (see SiteShell.anchors).
  static const visa = '/courses?section=visa';
  static const contact = '/about?section=contact';

  static String courseById(String id) => '/courses/$id';
}

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = [
    GetPage(name: Routes.home, page: () => const HomePage()),
    GetPage(name: Routes.courses, page: () => const CoursesPage()),
    GetPage(name: Routes.courseDetails, page: () => const CourseDetailsPage()),
    GetPage(name: Routes.about, page: () => const AboutPage()),
    GetPage(name: Routes.login, page: () => const AuthPage()),
    GetPage(name: Routes.portal, page: () => const PortalPage()),
  ];
}

/// All controllers are registered here, so no page needs its own binding file.
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CoursesController(), fenix: true);
    Get.lazyPut(() => CheckoutController(), fenix: true);
    Get.lazyPut(() => AuthController(), fenix: true);
  }
}
```

---

## `lib/data/models.dart`

```dart
import 'package:flutter/widgets.dart';

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.badge,
    required this.duration,
    required this.mode,
    required this.note,
    this.badgeIsDark = false,
    this.details,
  });

  final String id;
  final String title;
  final String description;
  final String category; // ai-ict, language, career, visa
  final IconData icon;
  final String badge;
  final bool badgeIsDark; // dark badge text instead of blue
  final String duration;
  final String mode;
  final String note;
  final CourseDetails? details; // null = no price or curriculum yet
}

class CourseDetails {
  const CourseDetails({
    required this.batch,
    required this.summary,
    required this.price,
    required this.priceNote,
    required this.facts,
    required this.modules,
    required this.benefits,
  });

  final String batch;
  final String summary;
  final String price;
  final String priceNote;
  final List<StatItem> facts;
  final List<CourseModule> modules;
  final List<String> benefits;
}

class CourseModule {
  const CourseModule(this.title, this.description, this.weeks);

  final String title;
  final String description;
  final String weeks;
}

/// Icon + title + text + small tag. Used by Home programs and learning methods.
class InfoItem {
  const InfoItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.tag,
  });

  final IconData icon;
  final String title;
  final String description;
  final String tag;
}

class StatItem {
  const StatItem(this.value, this.label, [this.note = '']);

  final String value;
  final String label;
  final String note;
}

class ScheduleItem {
  const ScheduleItem(this.title, this.time);

  final String title;
  final String time;
}
```

---

## `lib/data/app_data.dart`

```dart
import 'package:material_symbols_icons/symbols.dart';

import 'models.dart';

/// All static content of the website lives here.
/// Phase 2 replaces these lists with API responses inside the controllers.
class AppData {
  AppData._();

  static const brand = 'Korea Residency and Education Center (KREC)';
  static const phone = '01330009565';
  static const address = '247 Senpara Parbata (Adarsha School Gate No.2), Mirpur 10, Dhaka 1216';

  static const categories = {
    'all': 'All Programs',
    'ai-ict': 'AI & ICT',
    'language': 'Korean Language',
    'career': 'Core Skill & Earning',
    'visa': 'Visa Prep',
  };

  static const wallets = ['bKash', 'Nagad', 'Rocket'];

  static const homeStats = [
    StatItem('98%', 'Visa Success Rate'),
    StatItem('D-2 / D-4', 'Study Visa Approved'),
    StatItem('1,200+', 'Students Enrolled'),
  ];

  static const aboutStats = [
    StatItem('98%', 'Visa Approval Rate', 'Verified D-2 & D-4 student outcomes'),
    StatItem('1,200+', 'Students Enrolled', 'Across AI, ICT & Korean cohorts'),
    StatItem('18+', 'Partner Universities', 'Direct admission & scholarship links'),
    StatItem('24/7', 'AI & Advisor Support', 'Continuous portal & hotline guidance'),
  ];

  static const programs = [
    InfoItem(
      icon: Symbols.psychology,
      title: 'AI & ICT Student Course',
      description: 'Advanced Python, ML, Cloud & ICT foundational tracks tailored for global tech standards.',
      tag: 'D-2 / D-4 Eligible',
    ),
    InfoItem(
      icon: Symbols.work_outline,
      title: 'Core Skill & Earning',
      description: 'Practical vocational skillsets, freelance prep, and career incubation for South Korean industrial standards.',
      tag: '100% Industry Linked',
    ),
    InfoItem(
      icon: Symbols.flight_takeoff,
      title: 'South Korea D-4 / D-2 Visa',
      description: 'Comprehensive academic language & study visa assistance from residence registration to departure.',
      tag: 'Approved Status', // this one uses AppBadge.success
    ),
  ];

  static const methods = [
    InfoItem(
      icon: Symbols.smart_toy,
      title: '24/7 Post-Class AI Mentor',
      description: 'Learning continues after class—our AI Mentor debugs code, explains ICT concepts, and quizzes you anytime.',
      tag: 'Always-On Support',
    ),
    InfoItem(
      icon: Symbols.terminal,
      title: 'Project-First Micro Labs',
      description: 'Skip passive slides. Every session ships a working Python, Web, or AI module into your live student portfolio.',
      tag: 'Hands-On Output',
    ),
    InfoItem(
      icon: Symbols.groups,
      title: 'BD–Korea Hybrid Mentorship',
      description: 'Learn in Dhaka with local instructors while receiving weekly technical & academic reviews from Korean mentors.',
      tag: 'Global Standards',
    ),
    InfoItem(
      icon: Symbols.speed,
      title: 'Adaptive Skill Sprints',
      description: 'Weekly skill checkpoints adjust your practice exercises to your exact pace—from school beginner to university pro.',
      tag: 'Personalized Pace',
    ),
    InfoItem(
      icon: Symbols.workspace_premium,
      title: 'Career & Visa Simulation',
      description: 'Mock freelance client briefs, tech interviews, and D-2 / D-4 embassy prep integrated right into your final weeks.',
      tag: 'Outcome Driven',
    ),
  ];

  /// value = title, label = text under it
  static const earnSteps = [
    StatItem('Master in Class', 'Live AI, ICT & Korean labs'),
    StatItem('AI Mentor 24/7', 'After-class IT skill coaching'),
    StatItem('Earn Globally', 'Freelance & Korea tech roles'),
  ];

  static const courses = [
    Course(
      id: 'ict-ai-mentor',
      title: 'ICT Learning With AI Mentor',
      description: 'Hands-on Python, Machine Learning, Cloud fundamentals, and applied AI project labs for university and industry readiness.',
      category: 'ai-ict',
      icon: Symbols.psychology,
      badge: 'Batch 14 Open',
      duration: '16 Weeks',
      mode: 'Online / Offline',
      note: 'D-2 / D-4 Eligible',
      details: CourseDetails(
        batch: 'AI & ICT · BATCH 14 OPEN',
        summary: 'Master Python programming, practical Machine Learning, Cloud fundamentals, and AI-assisted software workflows—built specifically for Bangladeshi students preparing for South Korean universities and global tech careers.',
        price: '৳18,500',
        priceNote: 'Full 16-Week Cohort',
        facts: [
          StatItem('16 Weeks', '3 Live Classes / Week'),
          StatItem('Hybrid Mode', 'Mirpur 10 Lab & Online'),
          StatItem('4.9 / 5.0', '180+ Alumni Reviews'),
        ],
        modules: [
          CourseModule('Python & Algorithmic Foundations', 'Core syntax, data structures, and problem-solving with 24/7 AI Mentor code reviews.', 'Weeks 1–4'),
          CourseModule('Applied Machine Learning & AI Tools', 'Model training, prompt engineering, and building real-world AI assistant applications.', 'Weeks 5–9'),
          CourseModule('Cloud Infrastructure & ICT Systems', 'Linux essentials, REST APIs, database design, and deploying scalable web apps.', 'Weeks 10–13'),
          CourseModule('Capstone Project & Korean Tech Prep', 'Portfolio defense, scholarship SOP workshop, and D-2 / D-4 university readiness review.', 'Weeks 14–16'),
        ],
        benefits: [
          '24/7 AI Mentor & Student Portal Access',
          'Verified KREC Completion Certificate',
          '1-on-1 D-2 / D-4 Korea Study Counseling',
        ],
      ),
    ),
    Course(
      id: 'full-stack-blockchain',
      title: 'Full-Stack Web & Blockchain',
      description: 'Modern TypeScript, React, backend APIs, and cloud deployment workflows aligned with Korean tech company engineering standards.',
      category: 'ai-ict',
      icon: Symbols.code,
      badge: 'Project Based',
      duration: '14 Weeks',
      mode: 'Hybrid Lab',
      note: 'Portfolio Included',
    ),
    Course(
      id: 'core-skill-earning',
      title: 'Core Skill & Earning Incubation',
      description: 'Practical UI/UX design, data analytics, and global freelancing preparation so students build income while studying.',
      category: 'career',
      icon: Symbols.work_outline,
      badge: 'Industry Linked',
      badgeIsDark: true,
      duration: '12 Weeks',
      mode: 'Live Mentorship',
      note: 'Career Track',
    ),
    Course(
      id: 'young-innovators',
      title: 'School-to-Global Young Innovators',
      description: 'Early ICT literacy, logical problem-solving, and AI tool fluency for high school students aiming for international STEM degrees.',
      category: 'ai-ict',
      icon: Symbols.rocket_launch,
      badge: 'School Level',
      duration: '10 Weeks',
      mode: 'Weekend Cohort',
      note: 'Grades 8–12',
    ),
  ];

  static const schedule = [
    ScheduleItem('Korean Language Seminar', '10:30 – 12:00'),
    ScheduleItem('AI & ICT Practical Lab', '14:00 – 16:30'),
    ScheduleItem('Visa Consultation Slot', '16:45'),
  ];

  static const visaSteps = ['Documents', 'Verification', 'Interview', 'Visa Ready'];
}
```

---

## `lib/controllers/courses_controller.dart`

```dart
import 'package:get/get.dart';

import '../data/app_data.dart';
import '../data/models.dart';

class CoursesController extends GetxController {
  final courses = <Course>[].obs;
  final category = 'all'.obs;

  @override
  void onInit() {
    super.onInit();
    courses.assignAll(AppData.courses); // Phase 2: load from the API here
  }

  List<Course> get visibleCourses => category.value == 'all'
      ? courses.toList()
      : courses.where((c) => c.category == category.value).toList();

  void selectCategory(String id) => category.value = id;

  /// Unknown ids fall back to the first course, the only one with full details.
  Course byId(String? id) => courses.firstWhere(
        (c) => c.id == id && c.details != null,
        orElse: () => courses.first,
      );
}
```

---

## `lib/controllers/checkout_controller.dart`

```dart
import 'package:get/get.dart';

import '../data/app_data.dart';

/// Selected wallet, shared by the Course Details and Login pages.
class CheckoutController extends GetxController {
  final wallet = AppData.wallets.first.obs;

  void selectWallet(String name) => wallet.value = name;
}
```

---

## `lib/controllers/auth_controller.dart`

```dart
import 'package:get/get.dart';

import '../data/app_data.dart';

/// Phase 1: only switches the Login / Register tab and the program dropdown.
/// Phase 2: add OTP, login and token logic here.
class AuthController extends GetxController {
  final isLogin = true.obs;
  final program = AppData.courses.first.title.obs;

  void showLogin() => isLogin.value = true;
  void showRegister() => isLogin.value = false;
  void selectProgram(String? title) => program.value = title ?? program.value;
}
```

---

## `lib/widgets/glass_box.dart`

```dart
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/app_colors.dart';

/// The glass looks used in the HTML (.krec-glass, .krec-glass-card, ...).
enum GlassStyle {
  panel([Color(0x7AFFFFFF), Color(0x7AFFFFFF)], Offset(0, 16), 40, -8, 0.14),
  card([Color(0x9CFDFEFE), Color(0x8EFBFCFE)], Offset(0, 18), 44, -10, 0.14),
  portalCard([Color(0x9EFFFFFF), Color(0x59F1F5F9)], Offset(0, 18), 44, -10, 0.14),
  pill([Color(0x59F1F5F9), Color(0x59F1F5F9)], Offset(0, 12), 28, -6, 0.12),
  badge([Color(0x94FFFFFF), Color(0x94FFFFFF)], Offset(0, 6), 16, -4, 0.10);

  const GlassStyle(this.colors, this.offset, this.blur, this.spread, this.shadowOpacity);

  final List<Color> colors;
  final Offset offset;
  final double blur; // CSS blur radius
  final double spread;
  final double shadowOpacity;
}

/// Frosted glass container. Every card, pill, badge and field uses this.
///
/// Set [frost] only on a top level box (navbar, card, footer). A glass box inside
/// another one must keep it false: CSS does not blur there either, and each extra
/// BackdropFilter makes scrolling slower.
class GlassBox extends StatelessWidget {
  const GlassBox({
    super.key,
    required this.child,
    this.style = GlassStyle.panel,
    this.radius = 28,
    this.padding = EdgeInsets.zero,
    this.frost = false,
  });

  final Widget child;
  final GlassStyle style;
  final double radius; // use 999 for a full pill
  final EdgeInsets padding;
  final bool frost;

  static const double border = 1.5;

  // CSS: blur(36px) saturate(150%)
  static final ui.ImageFilter _frostFilter = ui.ImageFilter.compose(
    outer: const ColorFilter.matrix(<double>[
      1.3935, -0.3575, -0.0360, 0, 0, //
      -0.1065, 1.1425, -0.0360, 0, 0, //
      -0.1065, -0.3575, 1.4640, 0, 0, //
      0, 0, 0, 1, 0, //
    ]),
    inner: ui.ImageFilter.blur(sigmaX: 36, sigmaY: 36),
  );

  @override
  Widget build(BuildContext context) {
    Widget content = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: const Alignment(-0.42, -0.91), // CSS 155deg
          end: const Alignment(0.42, 0.91),
          colors: style.colors,
        ),
      ),
      child: Padding(padding: padding + const EdgeInsets.all(border), child: child),
    );
    if (frost) content = BackdropFilter.grouped(filter: _frostFilter, child: content);

    return CustomPaint(
      foregroundPainter: _GlassPainter(style, radius.r),
      child: ClipRRect(borderRadius: BorderRadius.circular(radius.r), child: content),
    );
  }
}

/// Paints what BoxDecoration cannot: a shadow that stays OUTSIDE the box (a normal
/// BoxShadow shows through translucent glass as grey), the white edge, and the
/// bright line along the top.
class _GlassPainter extends CustomPainter {
  const _GlassPainter(this.style, this.radius);

  final GlassStyle style;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final corner = Radius.circular(math.min(radius, size.shortestSide / 2));
    final box = RRect.fromRectAndRadius(rect, corner);

    // 1. Shadow, clipped so nothing is drawn under the glass.
    canvas.save();
    canvas.clipPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(rect.inflate(120))
        ..addRRect(box),
    );
    canvas.drawRRect(
      box.shift(style.offset).inflate(style.spread),
      Paint()
        ..color = AppColors.text.withValues(alpha: style.shadowOpacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, style.blur / 2),
    );
    canvas.restore();

    // 2. Bright line along the top edge (CSS inset 0 1.5px 0).
    final inner = box.deflate(GlassBox.border);
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRRect(inner),
        Path()..addRRect(inner.shift(const Offset(0, GlassBox.border))),
      ),
      Paint()..color = const Color(0xF2FFFFFF),
    );

    // 3. White edge.
    canvas.drawRRect(
      box.deflate(GlassBox.border / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = GlassBox.border
        ..color = const Color(0xD9FFFFFF),
    );
  }

  @override
  bool shouldRepaint(_GlassPainter old) => old.style != style || old.radius != radius;
}
```

---

## `lib/widgets/canvas_background.dart`

```dart
import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// White page with three soft ice-blue glows. Wrap the WHOLE scrolling page with it,
/// not only the visible screen, because the glows are placed by page height.
class CanvasBackground extends StatelessWidget {
  const CanvasBackground({super.key, required this.child, this.showWave = false});

  final Widget child;
  final bool showWave; // Home page only

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(painter: _CanvasPainter(showWave), child: child),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  const _CanvasPainter(this.showWave);

  final bool showWave;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.surface);
    // x, y, radiusX, radiusY as parts of the page size, like the CSS gradients.
    _glow(canvas, size, 0.50, 0.92, 0.80, 0.40, AppColors.iceBlue, 0.75, 0.65);
    _glow(canvas, size, 0.88, 0.72, 0.65, 0.55, AppColors.skyMist, 0.85, 0.60);
    _glow(canvas, size, 0.15, 0.18, 0.75, 0.50, AppColors.iceBlue, 0.95, 0.65);
    if (showWave) _wave(canvas, size);
  }

  void _glow(Canvas canvas, Size size, double x, double y, double rx, double ry, Color color,
      double opacity, double end) {
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate(size.width * x, size.height * y);
    canvas.scale(size.width * rx, size.height * ry); // unit circle becomes the ellipse
    canvas.drawCircle(
      Offset.zero,
      1,
      Paint()
        ..shader = RadialGradient(
          colors: [color.withValues(alpha: opacity), color.withValues(alpha: 0)],
          stops: [0, end],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: 1)),
    );
    canvas.restore();
  }

  // The SVG ribbon: viewBox 1440 x 360, stretched to full width and 384px height,
  // centred on the page, 60% opacity.
  void _wave(Canvas canvas, Size size) {
    const height = 384.0;
    canvas.save();
    canvas.translate(0, (size.height - height) / 2);
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, height));
    canvas.scale(size.width / 1440, height / 360);

    final ribbon = Path()
      ..moveTo(-40, 220)
      ..cubicTo(320, 90, 640, 320, 1020, 180)
      ..cubicTo(1240, 100, 1380, 160, 1480, 120)
      ..lineTo(1480, 360)
      ..lineTo(-40, 360)
      ..close();
    canvas.drawPath(
      ribbon,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.iceBlue.withValues(alpha: 0.48),
            AppColors.skyMist.withValues(alpha: 0.27),
            AppColors.iceBlue.withValues(alpha: 0.42),
          ],
        ).createShader(const Rect.fromLTWH(0, 100, 1440, 220)),
    );

    final line = Path()
      ..moveTo(-40, 270)
      ..cubicTo(380, 160, 720, 340, 1100, 210)
      ..cubicTo(1280, 150, 1400, 200, 1480, 170);
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColors.skyMist.withValues(alpha: 0.42),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CanvasPainter old) => old.showWave != showWave;
}
```

---

## `lib/widgets/site_shell.dart`

```dart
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
import 'small_widgets.dart';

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
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 32.w), child: child),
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
                        style: IconButton.styleFrom(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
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
              children: [Flexible(child: brand), Flexible(flex: 2, child: contact)],
            ),
    );
  }
}
```

---

## `lib/widgets/app_button.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/app_colors.dart';
import '../core/app_text.dart';
import 'glass_box.dart';

/// Pill button. `primary: true` is solid blue, `primary: false` is white glass.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.primary = true,
    this.leading,
    this.trailing,
    this.expand = false,
    this.paddingX = 24,
    this.paddingY = 8,
    this.glow = false,
    this.textColor,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;
  final IconData? leading;
  final IconData? trailing;
  final bool expand; // full width
  final double paddingX;
  final double paddingY;
  final bool glow; // .krec-btn-primary blue shadow
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final color = textColor ?? (primary ? AppColors.onPrimary : AppColors.text);
    final content = Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingX.w, vertical: paddingY.h),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8.w,
        children: [
          if (leading != null) Icon(leading, size: 16.sp, color: color),
          Flexible(
            child: SelectionContainer.disabled(
              child: Text(label, style: AppText.labelLg.copyWith(color: color), textAlign: TextAlign.center),
            ),
          ),
          if (trailing != null) Icon(trailing, size: 16.sp, color: color),
        ],
      ),
    );

    final tappable = Material(
      color: primary ? AppColors.primary : Colors.transparent,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        hoverColor: primary ? AppColors.royalBlue : AppColors.surface,
        child: content,
      ),
    );

    return Semantics(
      button: true,
      child: primary
          ? DecoratedBox(
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                shadows: [
                  if (glow)
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.38),
                      offset: const Offset(0, 10),
                      blurRadius: 24,
                      spreadRadius: -6,
                    )
                  else
                    const BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2),
                ],
              ),
              child: tappable,
            )
          : GlassBox(radius: 999, child: tappable),
    );
  }
}
```

---

## `lib/widgets/small_widgets.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/app_colors.dart';
import '../core/app_text.dart';
import 'glass_box.dart';

/// Small rounded label. `AppBadge` is glass, `AppBadge.success` is green.
class AppBadge extends StatelessWidget {
  const AppBadge(this.label, {super.key, this.icon, this.color = AppColors.primary, this.wide = false})
      : success = false;

  const AppBadge.success(this.label, {super.key, this.icon})
      : color = AppColors.successText,
        wide = false,
        success = true;

  final String label;
  final IconData? icon;
  final Color color;
  final bool wide; // 16px side padding (section badges) instead of 8px
  final bool success;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: wide ? 16.w : 8.w, vertical: 4.h);
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4.w,
      children: [
        if (icon != null)
          Icon(icon, size: 14.sp, color: success ? AppColors.success : AppColors.skyCyan),
        Flexible(child: Text(label, style: AppText.labelSm.copyWith(color: color))),
      ],
    );
    if (success) {
      return Container(
        padding: padding,
        decoration: const ShapeDecoration(color: AppColors.successBg, shape: StadiumBorder()),
        child: content,
      );
    }
    return GlassBox(style: GlassStyle.badge, radius: 999, padding: padding, child: content);
  }
}

/// 44px ice-blue square with a blue icon.
class IconTile extends StatelessWidget {
  const IconTile(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.r,
      height: 44.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Icon(icon, size: 22.sp, color: AppColors.primary),
    );
  }
}

/// Blue text link with an optional arrow, like "Learn More ->".
class TextLink extends StatelessWidget {
  const TextLink(this.label, {super.key, required this.onTap, this.icon});

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: InkWell(
        onTap: onTap,
        hoverColor: Colors.transparent,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4.w,
          children: [
            Flexible(
              child: SelectionContainer.disabled(
                child: Text(label, style: AppText.labelLg.copyWith(color: AppColors.primary)),
              ),
            ),
            if (icon != null) Icon(icon, size: 16.sp, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

/// 1px line used above card footers.
class GlassDivider extends StatelessWidget {
  const GlassDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(height: 1, color: AppColors.line);
}
```

---

## `lib/widgets/glass_field.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_colors.dart';
import '../core/app_routes.dart';
import '../core/app_text.dart';
import 'glass_box.dart';

/// Label + frosted text input.
class GlassField extends StatelessWidget {
  const GlassField({
    super.key,
    required this.label,
    required this.hint,
    this.prefix,
    this.obscure = false,
    this.mono = false,
    this.keyboardType,
  });

  final String label;
  final String hint;
  final Widget? prefix; // "+880" text or an icon
  final bool obscure;
  final bool mono; // Red Hat Mono text, for numbers and codes
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final style = (mono ? AppText.mono : AppText.bodyLg).copyWith(color: AppColors.text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        Text(label, style: AppText.labelLg),
        GlassBox(
          style: GlassStyle.pill,
          radius: 24,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            spacing: 8.w,
            children: [
              if (prefix != null) prefix!,
              Expanded(
                child: TextField(
                  obscureText: obscure,
                  keyboardType: keyboardType,
                  style: style,
                  cursorColor: AppColors.primary,
                  decoration: InputDecoration.collapsed(
                    hintText: hint,
                    hintStyle: style.copyWith(color: AppColors.muted),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Pill search bar of the navbar and the portal header.
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key, required this.hint, this.showFilterIcon = true});

  final String hint;
  final bool showFilterIcon;

  // Phase 1: opens the course list. Phase 2: real search.
  void _submit() => Get.toNamed(Routes.courses);

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.pill,
      radius: 999,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Row(
        spacing: 8.w,
        children: [
          Icon(Symbols.search, size: 16.sp, color: AppColors.textBody),
          Expanded(
            child: TextField(
              onSubmitted: (_) => _submit(),
              style: AppText.bodyMd.copyWith(color: AppColors.text),
              cursorColor: AppColors.primary,
              decoration: InputDecoration.collapsed(
                hintText: hint,
                hintStyle: AppText.bodyMd.copyWith(color: AppColors.muted),
              ),
            ),
          ),
          if (showFilterIcon)
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: _submit,
                customBorder: const CircleBorder(),
                hoverColor: AppColors.iceBlue,
                child: SizedBox.square(
                  dimension: 28.r,
                  child: Icon(Symbols.tune, size: 16.sp, color: AppColors.primary),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
```

---

## `lib/widgets/option_pill.dart`

```dart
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
```

---

## `lib/widgets/responsive_grid.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Equal height cards in [columns] columns (CSS grid with items-stretch).
/// With one column the cards are simply stacked.
///
/// Children must not use LayoutBuilder: it does not work inside IntrinsicHeight.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.columns,
    required this.children,
    this.gap = 24,
    this.flex,
    this.stretch = true,
  });

  final int columns;
  final List<Widget> children;
  final double gap;
  final List<int>? flex; // column widths, e.g. [699, 493] for a 7 / 5 split
  final bool stretch; // false = cards keep their own height (items-start)

  @override
  Widget build(BuildContext context) {
    if (columns == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap.h,
        children: children,
      );
    }
    return Column(
      spacing: gap.h,
      children: [
        for (var start = 0; start < children.length; start += columns) _row(start),
      ],
    );
  }

  Widget _row(int start) {
    final row = Row(
      crossAxisAlignment: stretch ? CrossAxisAlignment.stretch : CrossAxisAlignment.start,
      spacing: gap.w,
      children: [
        for (var i = 0; i < columns; i++)
          Expanded(
            flex: flex?[i] ?? 1,
            child: start + i < children.length ? children[start + i] : const SizedBox.shrink(),
          ),
      ],
    );
    return stretch ? IntrinsicHeight(child: row) : row;
  }
}
```

---

## `lib/widgets/photo_frame.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_colors.dart';
import '../core/app_text.dart';
import '../core/responsive.dart';
import 'glass_box.dart';

/// Glass frame with a photo and a caption row. Used in the Home and About heroes.
class PhotoFrame extends StatelessWidget {
  const PhotoFrame({
    super.key,
    required this.asset,
    required this.alt,
    required this.caption,
    required this.code,
    this.icon,
    this.minPhotoHeight = 320,
  });

  final String asset;
  final String alt;
  final String caption;
  final String code; // mono text on the right
  final IconData? icon;
  final double minPhotoHeight;

  @override
  Widget build(BuildContext context) {
    final photo = ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: Image.asset(
        asset,
        width: double.infinity,
        fit: BoxFit.cover,
        semanticLabel: alt,
        errorBuilder: (_, _, _) => const ColoredBox(
          color: AppColors.iceBlue,
          child: Center(child: Icon(Symbols.school, size: 64, color: AppColors.primary)),
        ),
      ),
    );

    return GlassBox(
      frost: true,
      padding: EdgeInsets.all(16.r),
      child: Column(
        children: [
          // Desktop: fills the height of the card beside it. Below that: fixed 4:3.
          if (Responsive.isDesktop(context))
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: Stack(
                  children: [
                    SizedBox(height: minPhotoHeight.h), // keeps the minimum height
                    Positioned.fill(child: photo),
                  ],
                ),
              ),
            )
          else
            AspectRatio(aspectRatio: 4 / 3, child: photo),
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              spacing: 8.w,
              children: [
                if (icon != null) Icon(icon, size: 18.sp, color: AppColors.primary),
                Expanded(child: Text(caption, style: AppText.labelLg)),
                Flexible(child: Text(code, style: AppText.mono)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## `test/app_test.dart`

```dart
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:krec_web/main.dart';

const _fonts = {
  'AfacadFlux': ['AfacadFlux-SemiBold', 'AfacadFlux-Bold'],
  'RadioCanadaBig': ['RadioCanadaBig-Regular', 'RadioCanadaBig-SemiBold', 'RadioCanadaBig-Bold'],
  'RedHatMono': ['RedHatMono-Medium'],
  'NotoSansBengali': ['NotoSansBengali-Regular', 'NotoSansBengali-Bold'],
};

const _routes = ['/', '/courses', '/courses/ict-ai-mentor', '/about', '/login', '/portal'];
const _widths = [320.0, 390.0, 640.0, 767.0, 768.0, 834.0, 1023.0, 1024.0, 1280.0, 1440.0, 1920.0];

/// Opens every page at every important width. A RenderFlex overflow fails the test.
void main() {
  setUpAll(() async {
    // Without the real fonts the test text is much wider and overflows falsely.
    for (final font in _fonts.entries) {
      final loader = FontLoader(font.key);
      for (final file in font.value) {
        loader.addFont(rootBundle.load('assets/fonts/$file.ttf'));
      }
      await loader.load();
    }
  });

  for (final width in _widths) {
    for (final route in _routes) {
      testWidgets('$route has no layout error at ${width.toInt()}px', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 1000);
        addTearDown(tester.view.reset);
        addTearDown(Get.reset);

        await tester.pumpWidget(const KrecApp());
        await tester.pumpAndSettle();
        if (route != '/') {
          Get.toNamed(route);
          await tester.pumpAndSettle();
        }

        expect(tester.takeException(), isNull);
      });
    }
  }
}
```
