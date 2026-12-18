import 'package:flutter/gestures.dart';
import 'package:get/get.dart';

import '../data/app_data.dart';

/// Phase 1: only switches the Login / Register tab and the program dropdown.
/// Phase 2: add OTP, login and token logic here.
class AuthController extends GetxController {
  final isLogin = true.obs;
  final program = AppData.courses.first.title.obs;

  /// Taps on the "Register with Phone" words inside the login text.
  late final registerLink = TapGestureRecognizer()..onTap = showRegister;

  void showLogin() => isLogin.value = true;
  void showRegister() => isLogin.value = false;
  void selectProgram(String? title) => program.value = title ?? program.value;

  @override
  void onClose() {
    registerLink.dispose();
    super.onClose();
  }
}
