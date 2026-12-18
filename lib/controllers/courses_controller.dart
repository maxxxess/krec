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
  Course byId(String? id) =>
      courses.firstWhere((c) => c.id == id && c.details != null, orElse: () => courses.first);
}
