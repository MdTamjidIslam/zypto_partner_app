


import 'package:get/get.dart';

class SettingsController extends GetxController {
  /// App language
  final language = 'English'.obs; // 'বাংলা', 'English', etc.

  /// Theme
  final darkMode = false.obs;

  /// Notification preferences
  final orderSound = true.obs;
  final orderVibration = true.obs;
  final marketingNotification = false.obs;

  /// Restaurant behaviour
  final autoAcceptOrders = false.obs;
  final showOrderPreview = true.obs;

  void changeLanguage(String lang) {
    language.value = lang;
    // TODO: real app e ekhane Get.updateLocale(...) use korte paro
  }
}
