

import 'package:get/get.dart';

class PayoutItem {
  final String id;
  final String date;   // simple string for now
  final double amount;
  final String status; // e.g. "Paid", "Processing", "Failed"

  PayoutItem({
    required this.id,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class PaymentEarningController extends GetxController {
  // main balances
  final currentBalance = 15230.50.obs;
  final todayEarning = 1800.0.obs;
  final thisWeekEarning = 9820.0.obs;
  final thisMonthEarning = 42150.0.obs;

  // payout history
  final payouts = <PayoutItem>[
    PayoutItem(
      id: '#P-20251125',
      date: '2025-11-25',
      amount: 8200.0,
      status: 'Paid',
    ),
    PayoutItem(
      id: '#P-20251118',
      date: '2025-11-18',
      amount: 5600.0,
      status: 'Paid',
    ),
    PayoutItem(
      id: '#P-20251110',
      date: '2025-11-10',
      amount: 4100.0,
      status: 'Failed',
    ),
  ].obs;

  Future<void> refreshData() async {
    // TODO: ekhane API call kore real data load korba
    await Future.delayed(const Duration(milliseconds: 600));
  }
}
