


import 'package:get/get.dart';

import '../../../data/order_model.dart';



class OrdersController extends GetxController {
  final orders = <OrderModel>[
    OrderModel(
      id: '#1021',
      customer: 'Rahim',
      total: 520,
      status: 'ongoing',
      time: 'Today 12:30 PM',
    ),
    OrderModel(
      id: '#1020',
      customer: 'Karim',
      total: 320,
      status: 'completed',
      time: 'Today 11:05 AM',
    ),
    OrderModel(
      id: '#1019',
      customer: 'Fatema',
      total: 190,
      status: 'pending',
      time: 'Today 10:12 AM',
    ),
    OrderModel(
      id: '#1018',
      customer: 'Sabbir',
      total: 750,
      status: 'completed',
      time: 'Yesterday 09:55 PM',
    ),
  ].obs;

  /// filter helper
  List<OrderModel> byStatus(String status) {
    if (status == 'all') {
      return orders.toList();
    }
    return orders.where((o) => o.status == status).toList();
  }

  final isOnline = true.obs;

// pore ekhane:
// - loadFromApi()
// - updateStatus()
// - cancelOrder()
// etc add korte parba
}
