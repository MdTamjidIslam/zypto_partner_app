


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';

import '../../../routes/app_pages.dart';
import '../controllers/more_page_controller.dart';



class MorePageView extends GetView<MorePageController> {
  const MorePageView({super.key});

  @override
  Widget build(BuildContext context) {

    if (!Get.isRegistered<MorePageController>()) {
      Get.put<MorePageController>(MorePageController());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('More'),
      ),
      body: Obx(
            () => ListView(
          children: [
            const SizedBox(height: 16),

            // 🔹 Profile header (restaurant + owner + phone)
            ListTile(
              leading: const CircleAvatar(
                radius: 24,
                child: Icon(Icons.storefront),
              ),
              title: Text(
                controller.restaurantName.value,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                '${controller.ownerName.value} • ${controller.phone.value}',
              ),
              trailing: const Icon(Icons.edit),
              onTap: () {
                // TODO: Get.to(ProfileEditPage());
              },
            ),

            const SizedBox(height: 8),
            const Divider(),

             _MoreItem(
              icon: Icons.person_outline,
              label: 'Profile & documents', onTap: () {
                Get.toNamed(Routes.PROFILE_DOCUMENT);
             },
            ),
             _MoreItem(
              icon: Icons.account_balance_wallet_outlined,
              label: 'Payouts & earnings', onTap: () {
               Get.toNamed(Routes.PAYMENT_EARNING);
             },
            ),
             _MoreItem(
              icon: Icons.notifications_outlined,
              label: 'Notifications', onTap: () {
               Get.toNamed(Routes.NOTIFICATION);
             },
            ),
             _MoreItem(
              icon: Icons.settings_outlined,
              label: 'Settings', onTap: () {
                Get.toNamed(Routes.SETTINGS);
                },
            ),
             _MoreItem(
              icon: Icons.help_outline,
              label: 'Help & support', onTap: () {
               Get.toNamed(Routes.HELP_SUPPORT);
             },
            ),

            const Divider(),

             _MoreItem(
              icon: Icons.logout,
              label: 'Logout',
              isDestructive: true, onTap: () {  },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _MoreItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDestructive;
  final Callback onTap;

  const _MoreItem({
    required this.icon,
    required this.label,
    this.isDestructive = false, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(

      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : null,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isDestructive ? Colors.red : null,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {

        onTap();

        // TODO: navigation / logout logic (Get.to / Get.offAll)
      },
    );
  }
}
