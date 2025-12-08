



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/payment_earning_controller.dart';


class PaymentEarningView extends GetView<PaymentEarningController> {
  const PaymentEarningView({super.key});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'processing':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<PaymentEarningController>()) {
      Get.put(PaymentEarningController());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments & Earnings'),
      ),
      body: RefreshIndicator(
        onRefresh: controller.refreshData,
        child: Obx(
              () => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ===== Main balance card =====
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Current Balance',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '৳${controller.currentBalance.value.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // TODO: request payout flow
                              },
                              icon: const Icon(Icons.payments_outlined),
                              label: const Text('Request Payout'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: controller.refreshData,
                            icon: const Icon(Icons.refresh),
                            tooltip: 'Refresh',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ===== Earnings summary row =====
              Row(
                children: [
                  Expanded(
                    child: _SummaryTile(
                      label: 'Today',
                      amount:
                      controller.todayEarning.value.toStringAsFixed(0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _SummaryTile(
                      label: 'This week',
                      amount:
                      controller.thisWeekEarning.value.toStringAsFixed(0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _SummaryTile(
                      label: 'This month',
                      amount:
                      controller.thisMonthEarning.value.toStringAsFixed(0),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              const Text(
                'Payout history',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),

              if (controller.payouts.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      'No payouts yet',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              else
                ...controller.payouts.map((p) {
                  final color = _statusColor(p.status);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: color.withOpacity(0.12),
                        child: Icon(
                          Icons.payments_outlined,
                          color: color,
                        ),
                      ),
                      title: Text(
                        '৳${p.amount.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text('Payout ID: ${p.id}\nDate: ${p.date}'),
                      isThreeLine: true,
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          p.status,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                      ),
                      onTap: () {
                        // TODO: payout details page
                      },
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final String label;
  final String amount;

  const _SummaryTile({
    super.key,
    required this.label,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      child: Padding(
        padding:
        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style:
              const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              '৳$amount',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
