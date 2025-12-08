import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/overview_page_controller.dart';



class OverviewPageView extends GetView<OverviewPageController> {
  const OverviewPageView({super.key});

  @override
  Widget build(BuildContext context) {

    if (!Get.isRegistered<OverviewPageController>()) {
      Get.put<OverviewPageController>(OverviewPageController());
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overview'),
      ),
      body: Obx(
            () => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 🔹 Sales cards (today + month) – GetX values use kore
              Row(
                children: [
                  Expanded(
                    child: _OverviewStatCard(
                      title: "Today's Sales",
                      value: '৳${controller.todaySales.value.toStringAsFixed(0)}',
                      subtitle:
                      '${controller.todayOrders.value} orders completed',
                      icon: Icons.today,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _OverviewStatCard(
                      title: "This Month",
                      value: '৳${controller.monthSales.value.toStringAsFixed(0)}',
                      subtitle:
                      '${controller.monthOrders.value} orders',
                      icon: Icons.bar_chart,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // 🔹 Account health card
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Account Health',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          // Rating part
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Rating',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    controller.rating.value
                                        .toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(Icons.star, size: 20),
                                ],
                              ),
                            ],
                          ),

                          const Spacer(),

                          // On-time + cancel rate
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.end,
                            children: [
                              Text(
                                'On-time: ${controller.onTimeRate.value.toStringAsFixed(1)}%',
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Cancel: ${controller.cancelRate.value.toStringAsFixed(1)}%',
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),
                      const LinearProgressIndicator(
                        value: 0.85, // demo – pore controller diye nibe
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Your account health is Good. Keep low cancellation and high on-time preparation.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 Latest reviews
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(Icons.reviews_outlined),
                  title: const Text('Latest Reviews'),
                  subtitle: const Text(
                    '“Food was hot and fresh!”  •  “Fast delivery”',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // TODO: Get.to(ReviewsPage());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small reusable stat card
class _OverviewStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;

  const _OverviewStatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 22),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
