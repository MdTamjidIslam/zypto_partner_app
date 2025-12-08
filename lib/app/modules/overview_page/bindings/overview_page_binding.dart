import 'package:get/get.dart';

import '../controllers/overview_page_controller.dart';

class OverviewPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OverviewPageController>(
      () => OverviewPageController(),
    );
  }
}
