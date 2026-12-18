import 'package:get/get.dart';

import '../data/app_data.dart';

/// Selected wallet, shared by the Course Details and Login pages.
class CheckoutController extends GetxController {
  final wallet = AppData.wallets.first.obs;

  void selectWallet(String name) => wallet.value = name;
}
