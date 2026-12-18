# KREC Website (Flutter Web)

Rebuild the existing HTML design of KREC as a static Flutter Web site with GetX and ScreenUtil. It must look the same as the HTML on desktop, tablet and mobile.

## When the user says "start"

Build the complete website without asking questions.

1. Read `docs/DOCUMENTATION.md` fully, then `docs/CORE_CODE.md`.
2. Follow the build order in section 8 of the documentation, step by step. Before each page, read its HTML in `design/html/` from `<body` and open its three screenshots in `design/screens/`.
3. Run `flutter analyze` after each step and fix every problem before the next one.
4. Do the final check in section 9, including the screenshot comparison. Fix differences until the pages match.
5. Finish with a short report: what works, what could not be checked, and anything the owner must do (for example missing photos).

If work was interrupted, look at which files exist, find the current step and continue from there.

Stop and ask only if Flutter is not installed, or if something would delete the user's own files.

## Rules

- Flutter only for web. Packages: `get` 4.x, `flutter_screenutil`, `material_symbols_icons`, `url_launcher`. Add no others.
- Import `package:flutter/material.dart`, never `material_ui` (it does not work with GetX 4).
- Create only the files listed in section 2 of the documentation. No extra files, folders, layers or markdown reports.
- Colours from `AppColors`, text styles from `AppText`, content from `AppData`, glass from `GlassBox`. No raw values in pages.
- GetX for routes and state. ScreenUtil for sizes. `Responsive` for breakpoints. No `setState`.
- Reuse the custom widgets in `lib/widgets/`. Page-only parts are private classes in the page file.
- Keep code simple and readable: small widgets, clear names, `const`, few comments.
- Copy text exactly from the HTML. The only allowed differences are in section 3 of the documentation.
- Static only. No API, login logic or payment logic until the user asks for Phase 2 (section 11).
- Do not change anything in `design/`.

## Commands

```bash
flutter run -d chrome
flutter analyze
flutter test
flutter build web --release
```
