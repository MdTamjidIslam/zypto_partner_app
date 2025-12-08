import 'package:get/get.dart';

import '../../../data/order_model.dart';
import '../controllers/order_detail_controller.dart';

class OrderDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderDetailController>(
          () => OrderDetailController(Get.arguments as OrderModel),
    );
  }
}
