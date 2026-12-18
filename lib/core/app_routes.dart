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
