




import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  /// ===================== LOGIN FIELDS =====================
  final loginEmailC = TextEditingController();
  final loginPasswordC = TextEditingController();

  final isLoginLoading = false.obs;
  final loginPasswordObscure = true.obs;

  /// ===================== REGISTER FIELDS =====================
  final regNameC = TextEditingController();
  final regEmailC = TextEditingController();
  final regPhoneC = TextEditingController();
  final regPasswordC = TextEditingController();
  final regConfirmPasswordC = TextEditingController();

  final isRegisterLoading = false.obs;
  final regPasswordObscure = true.obs;
  final regConfirmPasswordObscure = true.obs;
  final acceptTerms = false.obs;

  /// 🔹 Merchant type (Restaurant / Grocery / Pharmacy)
  final merchantTypes = const ['Restaurant', 'Grocery', 'Pharmacy'];
  final selectedMerchantType = ''.obs; // user must choose

  @override
  void onClose() {
    // login
    loginEmailC.dispose();
    loginPasswordC.dispose();

    // register
    regNameC.dispose();
    regEmailC.dispose();
    regPhoneC.dispose();
    regPasswordC.dispose();
    regConfirmPasswordC.dispose();

    super.onClose();
  }

  /// ===================== LOGIN LOGIC =====================
  Future<void> login() async {
    final email = loginEmailC.text.trim();
    final password = loginPasswordC.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'Please enter email and password',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    isLoginLoading.value = true;

    try {
      // TODO: ekhane real login API call korbe
      await Future.delayed(const Duration(seconds: 1));

      Get.showSnackbar(
        const GetSnackBar(
          message: 'Login successful',
          duration: Duration(seconds: 2),
        ),
      );

      // TODO: home route change koro
       Get.offAllNamed("/bottom-navpage");
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          message: 'Login failed: $e',
          duration: const Duration(seconds: 2),
        ),
      );
    } finally {
      isLoginLoading.value = false;
    }
  }

  /// ===================== REGISTER LOGIC =====================
  Future<void> register() async {
    final name = regNameC.text.trim();
    final email = regEmailC.text.trim();
    final phone = regPhoneC.text.trim();
    final password = regPasswordC.text.trim();
    final confirm = regConfirmPasswordC.text.trim();
    final merchantType = selectedMerchantType.value;

    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'Please fill all required fields',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (merchantType.isEmpty) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'Please select merchant type',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (password.length < 6) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'Password must be at least 6 characters',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (password != confirm) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'Passwords do not match',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (!acceptTerms.value) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'You must accept the terms & conditions',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    isRegisterLoading.value = true;

    try {
      // TODO: ekhane registration API call korbe
      // payload e merchantType pathao:
      // {
      //   "name": name,
      //   "email": email,
      //   "phone": phone,
      //   "merchant_type": merchantType,
      //   "password": password,
      // }

      await Future.delayed(const Duration(seconds: 1));

      Get.showSnackbar(
        const GetSnackBar(
          message: 'Registration successful, you can login now',
          duration: Duration(seconds: 2),
        ),
      );

      // register success hole back to login
      Get.back();
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          message: 'Registration failed: $e',
          duration: const Duration(seconds: 2),
        ),
      );
    } finally {
      isRegisterLoading.value = false;
    }
  }
}
