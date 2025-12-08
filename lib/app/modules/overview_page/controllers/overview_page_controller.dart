




import 'package:get/get.dart';

class OverviewPageController extends GetxController {
  // আজকের বিক্রি
  final todaySales = 4200.0.obs;
  final todayOrders = 12.obs;

  // মাসিক বিক্রি
  final monthSales = 120000.0.obs;
  final monthOrders = 321.obs;

  // একাউন্ট health
  final rating = 4.6.obs;
  final cancelRate = 2.1.obs;  // %
  final onTimeRate = 96.3.obs; // %

// pore ekhane API theke load korar jonno method banate parbi:
// Future<void> loadFromApi() async { ... update values ... }
}
