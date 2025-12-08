


import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profile_document_controller.dart';


class ProfileDocumentView extends GetView<ProfileDocumentsController> {
  const ProfileDocumentView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<ProfileDocumentsController>()) {
      Get.put(ProfileDocumentsController());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Documents'),
      ),
      body: Obx(
            () => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Owner name'),
              subtitle: Text(controller.ownerName.value),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text('Email'),
              subtitle: Text(controller.email.value),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.badge_outlined),
              title: const Text('NID / ID Number'),
              subtitle: Text(controller.nidNumber.value),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.verified_user_outlined),
              title: const Text('Restaurant License'),
              subtitle: Text(controller.licenseStatus.value),
              trailing: Icon(
                controller.licenseStatus.value == 'Verified'
                    ? Icons.check_circle
                    : Icons.error_outline,
                color:
                controller.licenseStatus.value == 'Verified'
                    ? Colors.green
                    : Colors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
