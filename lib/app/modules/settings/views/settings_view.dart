



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  void _openLanguageSheet(BuildContext context) {
    final options = ['English', 'বাংলা'];

    Get.bottomSheet(
      SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const Text(
                'Choose language',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              ...options.map(
                    (lang) => Obx(
                      () => ListTile(
                    title: Text(lang),
                    trailing: controller.language.value == lang
                        ? const Icon(Icons.check, color: Colors.green)
                        : null,
                    onTap: () {
                      controller.changeLanguage(lang);
                      Get.back();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<SettingsController>()) {
      Get.put(SettingsController());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Obx(
            () => ListView(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'General',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ),

            // Language
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              subtitle: Text(controller.language.value),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openLanguageSheet(context),
            ),

            // Dark mode
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Dark mode'),
              value: controller.darkMode.value,
              onChanged: (v) {
                controller.darkMode.value = v;
                // TODO: theme apply korar logic
              },
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'Notifications',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ),

            // Order sound
            SwitchListTile(
              secondary: const Icon(Icons.volume_up_outlined),
              title: const Text('Order sound'),
              subtitle:
              const Text('Play sound when a new order arrives'),
              value: controller.orderSound.value,
              onChanged: (v) => controller.orderSound.value = v,
            ),

            // Vibration
            SwitchListTile(
              secondary: const Icon(Icons.vibration_outlined),
              title: const Text('Vibration'),
              subtitle:
              const Text('Vibrate on new order notification'),
              value: controller.orderVibration.value,
              onChanged: (v) => controller.orderVibration.value = v,
            ),

            // Marketing notifications
            SwitchListTile(
              secondary: const Icon(Icons.campaign_outlined),
              title: const Text('Marketing notifications'),
              subtitle:
              const Text('Campaign tips, news & promotions'),
              value: controller.marketingNotification.value,
              onChanged: (v) =>
              controller.marketingNotification.value = v,
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'Orders',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ),

            // Auto-accept orders
            SwitchListTile(
              secondary: const Icon(Icons.flash_on_outlined),
              title: const Text('Auto-accept orders'),
              subtitle: const Text(
                  'Automatically accept new orders when online'),
              value: controller.autoAcceptOrders.value,
              onChanged: (v) => controller.autoAcceptOrders.value = v,
            ),

            // Show order preview
            SwitchListTile(
              secondary: const Icon(Icons.visibility_outlined),
              title: const Text('Show order preview'),
              subtitle:
              const Text('Show full details on new order popup'),
              value: controller.showOrderPreview.value,
              onChanged: (v) => controller.showOrderPreview.value = v,
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
