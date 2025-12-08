import 'package:get/get.dart';

import '../controllers/payment_earning_controller.dart';

class PaymentEarningBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentEarningController>(
      () => PaymentEarningController(),
    );
  }
}
