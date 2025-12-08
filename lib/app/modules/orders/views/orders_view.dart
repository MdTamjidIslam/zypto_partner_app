import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../data/order_model.dart';
import '../../../routes/app_pages.dart';
import '../controllers/orders_controller.dart';

class OrdersView extends GetView<OrdersController> {
  const OrdersView({super.key});


  @override
  Widget build(BuildContext context) {

    if (!Get.isRegistered<OrdersController>()) {
      Get.put<OrdersController>(OrdersController());
    }
    return DefaultTabController(
      length: 4,
      child: Scaffold(

        appBar: AppBar(
          title: const Text('Orders'),
          bottom: const TabBar(
            isScrollable: false,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Ongoing'),
              Tab(text: 'Pending'),
              Tab(text: 'Completed'),
            ],
          ),
          actions: [
            Obx(
                  () {
                final online = controller.isOnline.value;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ছোট status dot
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: online ? Colors.green : Colors.red,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        online ? 'Online' : 'Offline',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: online ? Colors.green : Colors.red,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Switch(
                        value: online,
                        onChanged: (val) {
                          controller.isOnline.value = val;
                          // চাইলে ekhane API hit / status update korte paro
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        // appBar: AppBar(
        //   title: const Text('Orders'),
        //   bottom: const TabBar(
        //     isScrollable: false,
        //     tabs: [
        //       Tab(text: 'All'),
        //       Tab(text: 'Ongoing'),
        //       Tab(text: 'Pending'),
        //       Tab(text: 'Completed'),
        //
        //     ],
        //   ),
        // ),






        body: const TabBarView(
          children: [
            _OrderList(status: 'all'),
            _OrderList(status: 'ongoing'),
            _OrderList(status: 'pending'),
            _OrderList(status: 'completed'),
          ],
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final String status;
  const _OrderList({required this.status});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrdersController>();

    return Obx(() {
      final List<OrderModel> orders = controller.byStatus(status);

      if (orders.isEmpty) {
        return const Center(child: Text('No orders found'));
      }

      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(order.id.replaceAll('#', '')),
              ),
              title: Text(
                '${order.id} • ${order.customer}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(order.time),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '৳${order.total.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _OrderStatusChip(status: order.status),
                ],
              ),
              onTap: () {

                Get.toNamed(
                  Routes.ORDER_DETAIL,
                  arguments: order, // ⬅️ ei order jabe Get.arguments e
                );

                // TODO: Get.to(OrderDetailPage(order: order));
              },
            ),
          );
        },
      );
    });
  }
}

class _OrderStatusChip extends StatelessWidget {
  final String status;
  const _OrderStatusChip({required this.status});

  Color _bg() {
    switch (status) {
      case 'ongoing':
        return Colors.orange.withOpacity(.12);
      case 'completed':
        return Colors.green.withOpacity(.12);
      case 'pending':
        return Colors.red.withOpacity(.12);
      default:
        return Colors.grey.withOpacity(.12);
    }
  }

  Color _fg() {
    switch (status) {
      case 'ongoing':
        return Colors.orange.shade800;
      case 'completed':
        return Colors.green.shade800;
      case 'pending':
        return Colors.red.shade800;
      default:
        return Colors.grey.shade800;
    }
  }

  String _label() => status[0].toUpperCase() + status.substring(1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _bg(),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        _label(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: _fg(),
        ),
      ),
    );
  }




}
