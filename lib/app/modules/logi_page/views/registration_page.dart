



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_aontroller.dart';


class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<AuthController>()) {
      Get.put(AuthController());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create partner account'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Restaurant details',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 12),

                // Name
                TextField(
                  controller: controller.regNameC,
                  decoration: const InputDecoration(
                    labelText: 'Business / owner name',
                    prefixIcon: Icon(Icons.storefront),
                  ),
                ),
                const SizedBox(height: 12),

                // Email
                TextField(
                  controller: controller.regEmailC,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 12),

                // Phone
                TextField(
                  controller: controller.regPhoneC,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone number',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔹 Merchant type dropdown
                Obx(
                      () => DropdownButtonFormField<String>(
                    value: controller.selectedMerchantType.value.isEmpty
                        ? null
                        : controller.selectedMerchantType.value,
                    items: controller.merchantTypes
                        .map(
                          (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ),
                    )
                        .toList(),
                    decoration: const InputDecoration(
                      labelText: 'Merchant type',
                      prefixIcon: Icon(Icons.category_outlined),
                    ),
                    onChanged: (val) {
                      if (val != null) {
                        controller.selectedMerchantType.value = val;
                      }
                    },
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Security',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 12),

                // Password
                Obx(
                      () => TextField(
                    controller: controller.regPasswordC,
                    obscureText: controller.regPasswordObscure.value,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.regPasswordObscure.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          controller.regPasswordObscure.value =
                          !controller.regPasswordObscure.value;
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Confirm password
                Obx(
                      () => TextField(
                    controller: controller.regConfirmPasswordC,
                    obscureText:
                    controller.regConfirmPasswordObscure.value,
                    decoration: InputDecoration(
                      labelText: 'Confirm password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.regConfirmPasswordObscure.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          controller.regConfirmPasswordObscure.value =
                          !controller.regConfirmPasswordObscure.value;
                        },
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Terms & conditions
                Obx(
                      () => Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: controller.acceptTerms.value,
                        onChanged: (v) =>
                        controller.acceptTerms.value = v ?? false,
                      ),
                      const Expanded(
                        child: Text(
                          'I agree to the Terms & Conditions and Privacy Policy of this platform.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Register button
                Obx(
                      () => SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: controller.isRegisterLoading.value
                          ? null
                          : controller.register,
                      child: controller.isRegisterLoading.value
                          ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                          AlwaysStoppedAnimation(Colors.white),
                        ),
                      )
                          : const Text('Create account'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
