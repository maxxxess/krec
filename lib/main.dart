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
          // Same icon font axes as the HTML (Material Symbols default optical size 24).
          iconTheme: const IconThemeData(fill: 0, weight: 400, grade: 0, opticalSize: 24),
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
