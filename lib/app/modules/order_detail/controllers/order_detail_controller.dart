


import 'package:get/get.dart';
import '../../../data/order_model.dart';

class OrderDetailController extends GetxController {
  final OrderModel order;
  late RxString status;

  OrderDetailController(this.order);

  // constructor e order receive korbo


  // jodi status ke locally change korte chao (UI er jonno):


  @override
  void onInit() {
    status = order.status.obs;
    super.onInit();
  }

  void markAccepted() {
    // ekhane tumi chaile alada status use korte paro
    status.value = 'ongoing'; // or 'accepted'
  }

  void markCompleted() {
    status.value = 'completed';
  }
}
