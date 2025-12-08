


import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../data/app_notification.dart';

class NotificationController extends GetxController {
  final notifications = <AppNotification>[].obs;

  @override
  void onInit() {
    super.onInit();
    // demo data – pore API diye fill korba
    notifications.assignAll([
      AppNotification(
        id: '1',
        title: 'New order received',
        body: 'Order #12345 is waiting for confirmation.',
        time: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      AppNotification(
        id: '2',
        title: 'Payout processed',
        body: 'Your payout of ৳8,200 has been processed successfully.',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      AppNotification(
        id: '3',
        title: 'Account health update',
        body: 'Your cancellation rate has improved this week. Keep it up!',
        time: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);
  }

  void markAsRead(int index) {
    if (!notifications[index].isRead) {
      notifications[index].isRead = true;
      notifications.refresh();
    }
  }

  void markAllAsRead() {
    for (var n in notifications) {
      n.isRead = true;
    }
    notifications.refresh();
  }

  void removeAt(int index) {
    notifications.removeAt(index);
  }

  Future<void> refreshList() async {
    // TODO: ekhane API call diye latest notification niye ashba
    await Future.delayed(const Duration(milliseconds: 600));
  }
}