import 'package:get/get.dart';

import '../controllers/bottom_navpage_controller.dart';

class BottomNavpageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavpageController>(
      () => BottomNavpageController(),
    );
  }
}
