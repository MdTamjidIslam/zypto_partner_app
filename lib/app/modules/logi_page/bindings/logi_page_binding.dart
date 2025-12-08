import 'package:get/get.dart';

import '../controllers/auth_aontroller.dart';


class LogiPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
    );
  }
}
