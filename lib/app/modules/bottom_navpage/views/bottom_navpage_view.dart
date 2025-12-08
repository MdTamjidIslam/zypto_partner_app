


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../home/views/home_view.dart';
import '../../menu_page/views/menu_page_view.dart';
import '../../more_page/views/more_page_view.dart';
import '../../orders/views/orders_view.dart';
import '../../overview_page/views/overview_page_view.dart';
import '../controllers/bottom_navpage_controller.dart';

class BottomNavpageView extends GetView<BottomNavpageController> {
  const BottomNavpageView({super.key});

  @override
  Widget build(BuildContext context) {
    const pages = [
      OrdersView(),
      OverviewPageView(),
      MenuPageView(),
      MorePageView(),
    ];

    return Obx(
          () => Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.changeIndex,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Orders',
            ),
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Overview',
            ),
            NavigationDestination(
              icon: Icon(Icons.restaurant_menu_outlined),
              selectedIcon: Icon(Icons.restaurant_menu),
              label: 'Menu',
            ),
            NavigationDestination(
              icon: Icon(Icons.more_horiz),
              selectedIcon: Icon(Icons.more_horiz),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
