# KREC Website: Flutter Web Documentation

This is the full build plan for the KREC website (Korea Residency and Education Center, Mirpur 10, Dhaka). The design already exists as HTML. The job is to rebuild it in Flutter Web so it looks the same on desktop, tablet and mobile.

| | |
|---|---|
| Phase 1 (now) | Static website, 6 pages, no backend |
| Phase 2 (later) | Content, login, payment and portal come from an API |
| Stack | Flutter Web, GetX, ScreenUtil, Material Symbols icons |
| Code style | Simple, professional, shared custom widgets, no extra files |

**Where to look for what**

| Need | File |
|---|---|
| What to build and the rules | this file |
| Ready code for theme, glass, navbar, grid, data | `docs/CORE_CODE.md` |
| Exact text, spacing, icon of any element | `design/html/<page>.html` (start reading at `<body`) |
| How a page must look | `design/screens/<page>_<desktop, tablet or mobile>.png` |
| Original colour and type rules | `design/design_system.md` |

If two sources disagree, follow this order: section 3 of this file, then the HTML, then the screenshots, then `design_system.md`.

The screenshots were taken at 1440, 834 and 390px. The grey "photo" boxes are only there because the photos were offline when the screenshots were made.

---

## 1. Project setup

### 1.1 Requirements

- Flutter 3.29 or newer, stable channel. Check with `flutter --version`.
- Chrome, for preview.

### 1.2 Create the project

Run inside this folder. Files that already exist (docs, design, assets, icons) are kept.

```bash
flutter create --platforms web --project-name krec_web .
flutter pub add get:^4.7.3 flutter_screenutil:^5.9.3 material_symbols_icons url_launcher
flutter pub add flutter_web_plugins --sdk=flutter
```

Then delete `test/widget_test.dart`. It is replaced by `test/app_test.dart`.

### 1.3 Important: Material import

Newer Flutter versions moved Material into a separate package, so `flutter create` may write `import 'package:material_ui/material_ui.dart'` and add `material_ui` to `pubspec.yaml`.

**Do not use it in this project.** GetX 4 is built on `package:flutter/material.dart`, and the types of the two packages do not match.

- Always import `package:flutter/material.dart`.
- Run `flutter pub remove material_ui cupertino_ui` for whichever of the two was added.
- The deprecation warning about this import is expected. It is switched off in `analysis_options.yaml` below.

### 1.4 pubspec.yaml: assets and fonts

Put this in the `flutter:` section.

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/fonts/
  fonts:
    - family: AfacadFlux
      fonts:
        - asset: assets/fonts/AfacadFlux-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/AfacadFlux-Bold.ttf
          weight: 700
    - family: RadioCanadaBig
      fonts:
        - asset: assets/fonts/RadioCanadaBig-Regular.ttf
          weight: 400
        - asset: assets/fonts/RadioCanadaBig-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/RadioCanadaBig-Bold.ttf
          weight: 700
    - family: RedHatMono
      fonts:
        - asset: assets/fonts/RedHatMono-Medium.ttf
          weight: 500
    - family: NotoSansBengali
      fonts:
        - asset: assets/fonts/NotoSansBengali-Regular.ttf
          weight: 400
        - asset: assets/fonts/NotoSansBengali-Bold.ttf
          weight: 700
```

The fonts are bundled, so do not add `google_fonts`. NotoSansBengali is needed for the ৳ sign and for future Bangla text.

### 1.5 analysis_options.yaml

```yaml
include: package:flutter_lints/flutter.yaml

analyzer:
  errors:
    deprecated_member_use: ignore # see section 1.3

formatter:
  page_width: 100
```

### 1.6 Photos

The logo is already in `assets/images/logo.jpg`. Download the two photos:

```bash
curl -L -o assets/images/hero.jpg "https://lh3.googleusercontent.com/aida/ALJJyrCTxfisaydAtfdBciQrBF72FKrnRY2rnG23Oo9FvGsnihcP4uBOhtbbLkrSALHRJVzC8r71keV-nfHMldA0QfCdoXlfJ3MQUd8fmCT3jluNkxUZN1OnNR75SBL6VDUXEz5nZlI5gvefu6mfkyeH68KM_K3WtBn4HG1krMXHJFJ_tyKFQP1kiiUvNvCw6s2m8fo03AKBEpeugsi-WGE1Asv8M36K-CZ95XJ9K9agHc6NYFRCJgVAX2cLZ9PP_b0"
curl -L -o assets/images/campus.jpg "https://lh3.googleusercontent.com/aida/ALJJyrAUJ8MJ2t86uycC-G_cuUMWNE6eT31VU1L8x-vbfGrPjQNCtsmI_lIMVjSfYlasxFL1QkmGkHoCOuoYJ_X4uIV4iRPwz_oUUeSGRbr15JZLpVCywVlMIhpN_JwwxacrVJfo5MxwSyuLmIE1hMNeu5zl9yDn19GA6n0ipA2LrdkoCDp2rrolRSrDD4vK3jGH-qViO3iiRVg6q2Epo6eOprnc0phKEpdTwKrbI2jtyaF44cqLW6gVIrVBJGbT"
```

Check that both files are real images (`file assets/images/*.jpg`). These are temporary links from the design tool and may expire. If a download fails, delete the broken file and continue: `PhotoFrame` shows an ice-blue placeholder. Report it at the end so the owner can add `hero.jpg` and `campus.jpg` by hand.

### 1.7 web/index.html

- Title: `KREC | Korea Residency and Education Center`
- Meta description: `AI and ICT courses, Korean language and South Korea D-2 / D-4 student visa guidance in Mirpur 10, Dhaka.`
- Keep `<base href="$FLUTTER_BASE_HREF">`.
- Add a small loading screen inside `<body>`: white background, `assets/assets/images/logo.jpg` at 96px, centred. Remove it on the `flutter-first-frame` window event.
- In `web/manifest.json` set the name to `KREC`, and `theme_color` and `background_color` to `#FFFFFF`.

---

## 2. Project structure

```text
lib/
  main.dart                      app start, ScreenUtil, GetX
  core/
    app_colors.dart              all colours
    app_text.dart                all text styles
    app_routes.dart              route names, pages, controller binding
    responsive.dart              breakpoints, ScreenUtil design size
  data/
    models.dart                  Course, InfoItem, StatItem ...
    app_data.dart                all static content
  controllers/
    courses_controller.dart      course list and category filter
    checkout_controller.dart     selected wallet
    auth_controller.dart         login / register tab
  widgets/                       shared custom widgets
    glass_box.dart
    canvas_background.dart
    site_shell.dart              navbar, mobile menu, footer, page frame
    app_button.dart
    small_widgets.dart           AppBadge, IconTile, TextLink, GlassDivider
    glass_field.dart             GlassField, AppSearchBar
    option_pill.dart             OptionPill, WalletPicker
    responsive_grid.dart
    photo_frame.dart
  pages/
    home/home_page.dart
    home/methods_section.dart
    home/learn_to_earn_section.dart
    courses/courses_page.dart
    course_details/course_details_page.dart
    about/about_page.dart
    auth/auth_page.dart
    portal/portal_page.dart
    portal/portal_sidebar.dart
test/
  app_test.dart                  opens every page at 11 screen widths
```

This list is complete. Do not add other Dart files, folders or layers (no repositories, services, binding files, constants folders or barrel files) in Phase 1.

### Code rules

1. **Pages only put widgets together.** No raw colours, text styles or long text in a page. Use `AppColors`, `AppText` and `AppData`.
2. **Shared widget or private widget?** Used on two or more pages: `widgets/`. Used on one page: a private class (`_HeroCard`) in that page's file. Use widget classes, not `Widget buildSomething()` methods.
3. **GetX** is used for routes (`Get.toNamed`), controllers and `Obx`. Do not use `setState`. Keep each `Obx` around the smallest part that changes. Pages with a controller extend `GetView<XController>`.
4. **ScreenUtil** is used for every size: `.w` for width and horizontal space, `.h` for height and vertical space, `.r` for radius and squares, `.sp` for text and icons. `AppText`, `GlassBox(radius:)`, `ResponsiveGrid(gap:)` and `AppButton(paddingX:)` already do this inside, so pass plain numbers to them.
5. **Responsive choices** use `Responsive`. Do not write `MediaQuery` width checks in pages.
6. Keep a file under about 300 lines (`site_shell.dart` and `app_data.dart` may be longer). Comment only where the reason is not obvious.
7. Use `const` wherever possible. No `print`, no dead code, no TODO comments.

---

## 3. Approved changes to the HTML

The website must look like the HTML. These are the only allowed differences. They fix things that are broken in the HTML.

| # | In the HTML | In Flutter |
|---|---|---|
| 1 | "ICT Learing With AI Mentor" | "ICT Learning With AI Mentor" |
| 2 | "Block Chain" | "Blockchain" |
| 3 | "6 ACTIVE PROGRAMS" but only 4 courses | Number comes from the course list |
| 4 | Korean Language and Visa Prep filters show an empty area | Show the empty message from section 6.2 |
| 5 | No menu below 1024px | Menu button that opens a glass panel. On phones, Access Portal is inside it |
| 6 | Navbar breaks into two rows from 1024 to 1179px | Search bar is hidden at those widths |
| 7 | Selected "Register with Phone" tab has dark text on blue | White text |
| 8 | Portal sidebar is 1024px tall on phones, mostly empty | Natural height below 1024px |
| 9 | Portal background stops at 1280px with a visible edge | Background fills the full width |
| 10 | Curriculum text is squeezed on phones | Weeks label goes under the text below 640px |
| 11 | "Explore Programs" heading is squeezed on phones | "View All Courses" goes under the heading below 640px |
| 12 | Most links lead nowhere | Links follow section 5 |
| 13 | Program dropdown does not match the course list | Options come from the course list |

Do not "improve" anything else: no new sections, no new text, no new animation, no dark mode.

---

## 4. Design system

### 4.1 Colours

Defined in `AppColors`. HTML class names map like this:

| HTML class | Flutter | Value |
|---|---|---|
| `primary` | `primary` | `#0A58CA` |
| `royal-blue` | `royalBlue` | `#1D4ED8` |
| `sky-cyan` | `skyCyan` | `#0EA5E9` |
| `ice-blue` | `iceBlue` | `#E0F2FE` |
| `sky-mist` | `skyMist` | `#BAE6FD` |
| `on-surface` | `text` | `#0F172A` |
| `on-surface-variant` | `textBody` | `#1E293B` |
| `muted` | `muted` | `#565E74` |
| `outline-variant` | `line` | `#E2E8F0` |
| `success` | `success` | `#15803D` |
| `success-container` | `successBg` | `#DCFCE7` |
| `on-success-container` | `successText` | `#14532D` |

Never use black or dark grey glass.

### 4.2 Text

| HTML class | Flutter | Font | Size / line / weight |
|---|---|---|---|
| `text-display-lg` | `AppText.displayLg` | Afacad Flux | 48 / 54 / 700 |
| `text-display-lg-mobile` | `AppText.displayLgMobile` | Afacad Flux | 32 / 38 / 700 |
| `text-headline-lg` | `AppText.headlineLg` | Afacad Flux | 36 / 44 / 700 |
| `text-headline-lg-mobile` | `AppText.headlineLgMobile` | Afacad Flux | 26 / 32 / 700 |
| `text-headline-md` | `AppText.headlineMd` | Afacad Flux | 28 / 34 / 600 |
| `text-title-lg` | `AppText.titleLg` | Afacad Flux | 22 / 28 / 600 |
| `text-title-md` | `AppText.titleMd` | Afacad Flux | 18 / 24 / 600 |
| `text-body-lg` | `AppText.bodyLg` | Radio Canada Big | 16 / 26 / 400 |
| `text-body-md` | `AppText.bodyMd` | Radio Canada Big | 14 / 22 / 400 |
| `text-label-lg` | `AppText.labelLg` | Radio Canada Big | 14 / 20 / 600 |
| `text-label-sm` | `AppText.labelSm` | Radio Canada Big | 12 / 16 / 600 |
| `text-mono-md` | `AppText.mono` | Red Hat Mono | 13 / 18 / 500 |

On an icon, the text class gives its size: `text-title-lg` is 22, `text-title-md` 18, `text-body-lg` 16, `text-body-md` 14.

`max-w-prose` means a maximum width of about 600px (`ConstrainedBox`).

### 4.3 Spacing and radius

| HTML | px | | HTML | px |
|---|---|---|---|---|
| `gutter-xs` | 4 | | `rounded-sm` | 8 |
| `gutter-sm` | 8 | | `rounded` | 12 |
| `gutter-md` | 16 | | `rounded-md` | 16 |
| `gutter-lg` | 24 | | `rounded-lg` | 24 |
| `gutter-xl` | 32 | | `rounded-xl` | 28 |
| `section` | 48 | | `rounded-full` | 999 |
| `page-margin` | 32 | | | |

Plain Tailwind numbers are times 4: `w-11` is 44px, `w-9` is 36px, `min-h-80` is 320px.

### 4.4 Glass

| HTML class | Flutter | Used for |
|---|---|---|
| `krec-glass` | `GlassStyle.panel` | navbar, footer, cards on Home, Courses and About |
| `krec-glass-card` | `GlassStyle.card` | cards on Course Details and Login |
| `krec-glass-card` in the portal | `GlassStyle.portalCard` | Student Portal cards |
| `krec-glass-pill` | `GlassStyle.pill` | fields, rows inside cards, unselected options |
| `krec-glass-badge` | `GlassStyle.badge` | `AppBadge` |

Two rules matter:

- **`frost: true` only on top level glass.** Glass inside glass keeps `frost: false`. This matches how browsers draw it and keeps scrolling fast.
- **Never use a normal `BoxShadow` on glass.** It shows through as grey. `GlassBox` paints the shadow outside the box.

---

## 5. Routes and links

| Route | Page | Active nav item |
|---|---|---|
| `/` | Home | Home |
| `/courses` | Our Courses | Our Courses |
| `/courses/:id` | Course Details | Our Courses |
| `/about` | About Us | About Us |
| `/login` | Login, registration, checkout | no navbar |
| `/portal` | Student Portal | no navbar |

`?section=visa` on `/courses` scrolls to the course grid. `?section=contact` on `/about` scrolls to the contact cards. `SiteShell` handles this through `anchors`.

| Click | Goes to |
|---|---|
| Logo | `/` |
| Nav: Visa & Study | `Routes.visa` |
| Nav: Student Portal | `/portal` |
| Access Portal | `/login` |
| Home: Enroll Online, View All Courses, Start Learning to Earn | `/courses` |
| Home: Book Counseling | `Routes.contact` |
| Home program cards 1 and 2, Learn More | `/courses` |
| Home program card 3 (visa), Learn More | `Routes.visa` |
| Home: Preview AI Mentor | `/portal` |
| Course card: Enroll Online, course has `details` | `Routes.courseById(course.id)` |
| Course card: Enroll Online, course has no `details` | `Routes.contact` (no price exists yet) |
| Courses: Book Free Counseling | `Routes.contact` |
| Details: Back to Our Courses | `/courses` |
| Details: Purchase Course via Mobile Banking | `/login` |
| Details: Book Free Counseling First | `Routes.contact` |
| About: Explore Courses | `/courses` |
| About: Visit Dhaka Office | `SiteShell.scrollTo(context, 'contact')` |
| About: Call 01330009565 | `launchUrl(Uri.parse('tel:01330009565'))` |
| Login: Back to Courses | `/courses` |
| Login: Login to Student Portal, Verify Phone & Continue, Confirm Purchase & Enter Portal | `/portal` |
| Login: "Register with Phone" words in the login form | opens the register tab |
| Portal: My Courses, Browse More Courses | `/courses` |
| Portal: Continue Learning | `Routes.courseById('ict-ai-mentor')` |
| Portal: Hotline Support, Contact Advisor | `Routes.contact` |
| Portal: AI Learning & ICT, Visa Tracker, Student Schedule | scroll to that card |
| Send OTP, Download Guide, Open AI Tutor | `Get.snackbar('Coming soon', 'This feature is not available yet.')` |

**Phase 1 login and payment are only a demo.** Fields are not saved, checked or sent. Do not publish the payment form to real students before Phase 2.

---

## 6. Pages

Breakpoints: `sm` 640, `md` 768, `lg` 1024. Public pages use `SiteShell`, which already gives the background, navbar, footer, page width and the 48px gap between sections.

In the HTML, `justify-between` inside an equal height card means `Column(mainAxisAlignment: MainAxisAlignment.spaceBetween)`.

### 6.1 Home (`home.html`)

`SiteShell(active: 'Home', showWave: true)` with two children, so the gaps match the HTML (48px after the hero, 24px after that):

1. `_Hero`
2. `Column(spacing: 24.h)` with `_Programs`, `MethodsSection`, `LearnToEarnSection`

**Hero.** `ResponsiveGrid(columns: desktop 2, else 1)`.

- Left: `GlassBox(frost, padding 32)`, spaceBetween, at least 24px between blocks.
  - Badge (wide, star icon): `KREC GLOBAL EDUCATION PORTAL`. Then 16px, title (`displayLg` on desktop, `displayLgMobile` below), 16px, text (`bodyLg`).
  - Stats row with a 1px line above and below and 16px vertical padding: 3 equal columns from `AppData.homeStats`. Value `headlineMd`, label `bodyMd`. The second value has a `verified` icon (18, primary) before it.
  - `Wrap` with 16px gaps: **Enroll Online** (primary), **Book Counseling** (glass).
- Right: `PhotoFrame(asset: hero.jpg, icon: hub, caption: 'Bangladesh–Korea AI & Academic Bridge', code: 'KREC · DHAKA & SEOUL')`.

**Programs.** Heading row: `Explore Programs` (`headlineMd`), then `— AI, ICT & South Korea Pathways` (`bodyMd`), then `View All Courses` with an arrow on the right. Below, 24px lower: `ResponsiveGrid(columns: md 3, else 1)` from `AppData.programs`. Card: `GlassBox(frost, padding 24)`, spaceBetween, 16px gap.

- Top: `IconTile`, 16px, then title (`titleLg`) and text (`bodyMd`, 4px below).
- Bottom: `GlassDivider`, 8px, then `Learn More` link on the left and the tag on the right. The third card uses `AppBadge.success` with a `check_circle` icon.

**Methods** (`methods_section.dart`). Header: wide badge with `auto_awesome` icon `NEW TEACHING ARCHITECTURE`, title `Our Learning Methods`, text. On the right, two 40px round glass buttons (`chevron_left`, `chevron_right`). On phones they wrap below the text.

- Track: horizontal `SingleChildScrollView` with an `IntrinsicHeight` row, 24px gap, cards 320px wide. The buttons scroll by 340px in 300ms. Hide the scrollbar.
- Leave `clipBehavior: Clip.hardEdge` and add 8px bottom padding like the HTML.
- Card: `GlassBox(frost, padding 24)`, spaceBetween. Row with `IconTile` and `METHOD 01` ... `METHOD 05` (`mono`), 8px, title, 8px, text, 16px, badge.
- The `ScrollController` belongs to this section, so this widget may be a `StatefulWidget` to dispose it. Do not call `setState`.

**Learn to Earn** (`learn_to_earn_section.dart`). One `GlassBox(frost, padding 32)`. Desktop: 7 / 5 columns, 32px gap, centred vertically (a plain `Row` with flex 7 and 5). Below 1024px: stacked.

- Left, 16px gaps: wide badge (`bolt`) `BANGLADESH'S NEW-BORN AI-POWERED TECH BRAND`; title (`headlineLg`, on phones and tablets `headlineLgMobile`); text with **AI Mentor for ICT & IT Skills** in bold (`Text.rich`); three step boxes from `AppData.earnSteps` (3 columns from 640px, else stacked, 8px gap, pill glass, radius 24, padding 16, `STEP 01` in mono); buttons **Start Learning to Earn** (primary, arrow) and **Preview AI Mentor** (glass).
- Right: pill glass, radius 28, padding 24: the AI Mentor chat card. Header with a 36px round ice-blue icon, name, green `● Active After-Class Mode` and `ICT & IT`. Student message right aligned, max width 320. Mentor message full width with a primary border (2px left, 1.5px other sides, so use a primary coloured border around the glass). Last row: `Earning Readiness` and `86% · Client Ready`. Copy the messages from the HTML.

### 6.2 Our Courses (`courses.html`)

`SiteShell(active: 'Our Courses', anchors: {'visa': 1})` with three children. The page is `GetView<CoursesController>`.

1. **Header card:** `GlassBox(frost, padding 32)`. Wide badge (`school`) `ACADEMIC & SKILL TRACKS`, title (`headlineLg` on desktop, `displayLgMobile` below), text (`bodyLg`). On desktop the mono text `4 ACTIVE PROGRAMS` (from the list length) sits bottom right, below 1024px it goes under the text. Then 24px, divider, 8px, and a `Wrap` (8px gaps) of `OptionPill`s from `AppData.categories`.
2. **Grid:** `Obx` with `ResponsiveGrid(columns: lg 3, md 2, else 1)` from `controller.visibleCourses`.
   - Card: `GlassBox(frost, padding 24)`, spaceBetween. Row with `IconTile` and badge (`badgeIsDark` uses `AppColors.text`), 16px, title, 4px, text, 16px, `16 Weeks  ·  Online / Offline` (`mono` in `textBody`, 16px gaps, in a `Wrap`), 16px, divider, 8px, `Enroll Online` link with arrow on the left and the note (`labelSm`, `textBody`) on the right.
   - Empty list: one full width `GlassBox(frost, padding 32)` with `New batches will be announced soon.` (`titleLg`) and `Call or WhatsApp 01330009565 for details.` (`bodyMd`).
3. **Counseling banner:** `GlassBox(frost, padding 32)`. From 768px a row with the button on the right, below that stacked with a 24px gap. Text from the HTML.

### 6.3 Course Details (`course_details.html`)

`SiteShell(active: 'Our Courses', gap: 24)`. Course: `controller.byId(Get.parameters['id'])`, controller is `CoursesController`. All content comes from `course.details`.

1. **Back button:** pill glass, 16 x 4 padding, `arrow_back`, `Back to Our Courses`, left aligned.
2. `ResponsiveGrid(columns: desktop 2 else 1, flex: [699, 493], stretch: false)`:
   - **Left column** (24px gap), both cards `GlassStyle.card`, frost, padding 32:
     - Overview: row with wide badge (`psychology`, `details.batch`) and `AppBadge.success` (`verified`, `D-2 / D-4 Eligible`); title (`headlineLg` on desktop, `displayLgMobile` below); text; divider; 16px; three facts in equal columns (value `titleLg`, the third one in primary; label `bodyMd`).
     - Curriculum: `Course Curriculum` and `4 CORE MODULES` (from the list length). Rows with 8px gap: pill glass, radius 24, padding 16. A 36px ice-blue square with `01`, 16px, title (`titleMd`) and text, weeks on the right (`mono`, `textBody`). Below 640px the weeks go under the text.
   - **Right card** (`GlassStyle.card`, frost, padding 32, 24px gaps):
     - `PROGRAM TUITION` (`labelSm`, primary), price (`headlineLg`), `Full 16-Week Cohort`, badge `Installment Ready` on the right, 16px, divider.
     - `Select Mobile Banking Method`, 8px, `WalletPicker`, 12px, pill box (radius 24, padding 16) with `KREC Merchant (bKash)` in `Obx`, the phone number in mono and an `account_balance_wallet` icon.
     - Benefits with `check_circle` icons (16, success), 8px gap.
     - Divider, 8px, two full width buttons with an 8px gap: **Purchase Course via Mobile Banking** (primary, glow, `shopping_bag`), **Book Free Counseling First** (glass).

### 6.4 About Us (`about.html`)

`SiteShell(active: 'About Us', anchors: {'contact': 2})` with three children:

1. **Hero:** `ResponsiveGrid(columns: desktop 2 else 1)`. Left card like the Home hero without stats: badge (`public`) `BRAND IDENTITY & VISION`, title (`headlineLg` on desktop, `displayLgMobile` below), text, buttons **Explore Courses** (primary) and **Visit Dhaka Office** (glass). Right: `PhotoFrame(asset: campus.jpg, minPhotoHeight: 420, caption: 'Partner University Campuses in Seoul & Busan', code: 'D-2 · D-4 PATHWAYS')`.
2. **Stats:** `ResponsiveGrid(columns: desktop 4, else 2)` from `AppData.aboutStats`. Card: frost, padding 24, 4px gaps: value (`headlineLg`, primary), label (`labelLg`), note (`bodyMd`).
3. **Contact:** `ResponsiveGrid(columns: desktop 2 else 1)`, frost, padding 32, spaceBetween:
   - `handshake` tile, `Bangladesh–Korea Cultural Interface`, text, divider, three hashtag badges in a `Wrap`.
   - `location_on` tile, `Official Dhaka Center & Hotline`, address, phone in mono, divider, primary button **Call 01330009565** with a `call` icon.

### 6.5 Login, registration and checkout (`login.html`)

No `SiteShell`. Use `Scaffold`, `SelectionArea`, `BackdropGroup`, `SingleChildScrollView`, `CanvasBackground`, `ConstrainedBox(minHeight: screen)`, `PageWidth`. The two cards are centred vertically in the space under the header.

- **Header row:** 24px from the top. Left: glass pill (frost, 16 x 4 padding) with `BrandMark(subtitle: 'Student Access', size: 36)`. Right: pill glass button `Back to Courses` with `arrow_back`.
- **Cards:** `ResponsiveGrid(columns: desktop 2 else 1, flex: [699, 493])`, `GlassStyle.card`, frost, padding 32, spaceBetween. 32px above and below.
- **Left card:** wide badge (`phone_iphone`) `PHONE VERIFIED ACCESS`; `Student Account & Enrollment` (`headlineLg`); tab switcher: pill glass with 4px padding around two `OptionPill(plain: true, glow: true)`. It sits on the right of the title when there is room and below it otherwise, so use a `Wrap` with `spaceBetween`.
  - Login form (16px gaps): Phone Number (prefix `+880` in mono), Password or 6-Digit OTP (prefix `lock` icon, obscured), then a `Wrap` with the "Not registered yet?" text and the button **Login to Student Portal** (primary, glow, arrow).
  - Register form: Full Name and Target Program side by side from 768px; Mobile Number with a glass **Send OTP** button (radius 24) beside it; 6-Digit SMS Verification Code (mono); **Verify Phone & Continue** aligned right.
  - Target Program is a `DropdownButton` without underline in a pill `GlassBox`, with `isExpanded: true`, filled from the course titles, value in `AuthController.program`.
  - Bottom: divider, 16px, `Need registration support?` and `WhatsApp: 01330009565`.
- **Right card:** `Mobile Banking Checkout` with a `payments` icon; selected course box (`SELECTED COURSE`, title, price) from the first course; `Choose Wallet` with `WalletPicker`; `Sender bKash Number` (label changes with the wallet, in `Obx`) and `Transaction ID (TrxID)`, both mono; full width button **Confirm Purchase & Enter Portal** (primary, glow, `verified`).

### 6.6 Student Portal (`portal.html`)

No `SiteShell`. Same outer frame as the login page, then `Center`, max width 1280, padding 24. Desktop: row with a 24px gap, sidebar 256px wide and at least as tall as the screen minus 48px, then the content. Below 1024px: sidebar first, content under it. All cards `GlassStyle.portalCard`, frost, padding 32.

- **Sidebar** (`portal_sidebar.dart`, padding 24): `BrandMark(subtitle: 'STUDENT PORTAL', subtitleColor: primary, lineGap: 4)`, 16px, divider, 24px, links with a 4px gap (padding 16 x 8, radius 24, icon 16). `Portal Home` is selected: primary background, white text, blue glow. The others turn white on hover. Icons: `dashboard`, `menu_book`, `psychology`, `verified_user`, `calendar_today`, `support_agent`. Bottom: pill box `24/7 STUDENT DESK` with the phone number.
- **Content**, 24px gaps:
  - Header bar: `GlassStyle.panel`, frost, radius 999, padding 24 x 8. `AppSearchBar(hint: 'Search courses, visa status, AI assistance...', showFilterIcon: false)` 320px wide (full width below 640px, with the rest in a second row). Right: badge `AI Assistant · Online` (`smart_toy` icon in success), 36px avatar `TA`, name `Tasnim Ahmed`, ID `KREC-2026-0412` (name and ID hidden below 640px).
  - `Welcome back, Tasnim` (`headlineLg`), text, and the glass button **Browse More Courses** (`add` icon, primary text, 16 x 8 padding) on the right from 640px, else below.
  - `ResponsiveGrid(columns: desktop 2 else 1)`:
    1. **Course progress:** badge `ACTIVE MODULE`, title, `82%`, 10px progress bar (ice-blue track, primary fill), two lines with bold labels, divider, buttons **Continue Learning** (primary, glow) and **Download Guide** (glass), both 16 x 4 padding.
    2. **Visa tracker:** title, text, `AppBadge.success` (`check_circle`, `Approved`), 4 step boxes from `AppData.visaSteps` (4 columns from 640px, else 2, 8px gap; pill glass, radius 24, padding 8; icon 18, the last one is `verified` in success), divider, `Validity: 24 Months` and `Contact Advisor →`.
    3. **Schedule:** title, `TODAY`, rows from `AppData.schedule` (pill glass, radius 24, padding 16 x 8, 8px gap).
    4. **AI assistant:** `smart_toy` tile, title, text, hotline in mono, divider, button **Open AI Tutor** (primary, glow).

---

## 7. Responsive rules

| Width | Name | Main layout |
|---|---|---|
| under 640 | phone | one column |
| 640 to 767 | large phone | small inner grids get their columns |
| 768 to 1023 | tablet | courses 2 columns, programs 3 columns, heroes stacked, menu button |
| 1024 and up | desktop | full layout, content max 1280px |

**How ScreenUtil is used.** A fixed 1440 design size would make the website tiny on tablets and huge on large monitors. So `Responsive.designSize` keeps the scale at exactly 1 from 390px up, and 16.w is 16px, as in the HTML. Only phones narrower than 390px are scaled down, to a minimum of 80%. The layout itself changes through breakpoints. Do not replace this with a fixed design size.

**Avoiding overflow:**

- Text in a `Row` is always in `Expanded` or `Flexible`.
- Groups of buttons and badges use `Wrap`.
- No fixed height on anything that contains text.
- No `LayoutBuilder` inside `ResponsiveGrid` (it uses `IntrinsicHeight`).
- `AppBadge`, `TextLink` and buttons must not be stretched by a `Column`. Use `crossAxisAlignment: CrossAxisAlignment.start` or wrap them in `Align`.

---

## 8. Build order

| Step | Work | Finished when |
|---|---|---|
| 1 | Project setup (section 1) | `flutter pub get` works, photos checked |
| 2 | Create every file from `docs/CORE_CODE.md` | files are in place |
| 3 | Create the 6 pages with only their shell | `flutter analyze` is clean and the app starts |
| 4 | Home | matches the 3 screenshots |
| 5 | Our Courses, Course Details | match, filters and links work |
| 6 | About Us | matches, scroll to contact works |
| 7 | Login | matches, tabs and wallets work |
| 8 | Student Portal | matches |
| 9 | Final check (section 9) | everything passes |

The code in `docs/CORE_CODE.md` was checked for syntax, icon names and the main package APIs, but it was not compiled. If the analyzer or the running app shows a problem in it, fix it with the smallest change and keep the same look and file structure.

---

## 9. Final check

### 9.1 Commands

```bash
dart format .
flutter analyze          # no issues
flutter test             # 66 tests: 6 pages x 11 widths, no overflow
flutter build web --release
```

### 9.2 Compare with the design

Run `flutter run -d web-server --web-port 8080 --release` and take screenshots. The page scrolls inside Flutter, so make the window as tall as the page. Use any browser tool that is available, or Chrome. Chrome keeps about 90px of the window height for itself, so add 90 to the page height from the table and ignore the empty strip at the bottom of the image:

```bash
chrome --headless=new --window-size=1440,2039 --virtual-time-budget=15000 --screenshot=/tmp/home_desktop.png http://localhost:8080/
```

Page heights of the HTML design, in px:

| Page | 1440 wide | 834 wide | 390 wide |
|---|---|---|---|
| Home | 1949 | 3003 | 4329 |
| Our Courses | 1323 | 1439 | 2615 |
| Course Details | 1195 | 1725 | 3191 |
| About Us | 1245 | 2236 | 2802 |
| Login | 1024 | 1144 | 1366 |
| Student Portal | 1072 | 2373 | 2843 |

Desktop height should be within about 3%. Photos and the changes in section 3 (mostly on phones and in the portal) explain larger differences. Chrome does not open windows narrower than about 500px, so for 390px use device emulation (Playwright or DevTools).

Open each new screenshot and its file in `design/screens/` and compare: position, size, font, colour, glass, icons. Fix differences, then take the screenshot again.

### 9.3 Click through

- [ ] Every link in section 5
- [ ] Opening `/about?section=contact` and `/courses/ict-ai-mentor` directly, and refreshing them
- [ ] Browser back and forward
- [ ] Course filters, login tabs, wallets, learning methods slider
- [ ] Menu button at 390 and 834px
- [ ] ৳ is shown correctly
- [ ] No grey shade inside glass cards

---

## 10. Deployment

Upload `build/web`. The website uses clean URLs, so the host must send every unknown path to `index.html`, otherwise refreshing `/courses` gives a 404.

| Host | Setting |
|---|---|
| Firebase Hosting | `"rewrites": [{"source": "**", "destination": "/index.html"}]` |
| Netlify | file `_redirects` in `build/web`: `/* /index.html 200` |
| Vercel | `"rewrites": [{"source": "/(.*)", "destination": "/index.html"}]` |
| cPanel / Apache | `.htaccess`: `FallbackResource /index.html` |

---

## 11. Phase 2: making it dynamic

Do not build any of this in Phase 1. The structure is ready for it because pages read content through controllers or `AppData`, and only these places change.

1. Add one file, `lib/core/api_service.dart`, that does all HTTP calls.
2. Add `fromJson` to the classes in `models.dart`. For icons, the API sends a name such as `psychology` and the app maps it to a `Symbols` icon.
3. In each controller's `onInit`, replace `AppData` with an API call, and add `isLoading` and `error`.
4. Move the Home, About and portal lists into controllers the same way.
5. Protect `/portal` with a `GetMiddleware` that sends visitors without a login to `/login`.

| Feature | API needed |
|---|---|
| Courses, filter, search | `GET /courses`, `GET /courses/:id` |
| Registration | `POST /auth/otp`, `POST /auth/verify` |
| Login | `POST /auth/login` |
| Checkout | `POST /orders` with course, wallet, sender number and TrxID |
| Portal | `GET /me`, `GET /me/progress`, `GET /me/visa`, `GET /me/schedule` |
| AI Mentor | `POST /ai/chat` through the server, never with an API key in the app |
| Admin | manage courses, confirm payments, update visa steps |

Security rules for that phase:

- OTP and TrxID are checked on the server only. A student gets access after the payment is confirmed there.
- Prices come from the server, never from the app.
- No secret keys in Flutter code. Everything in a web build can be read by visitors.
