



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/help_support_controller.dart';

class HelpSupportView extends GetView<HelpSupportController> {
  const HelpSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HelpSupportController>()) {
      Get.put(HelpSupportController());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: RefreshIndicator(
        onRefresh: controller.refreshHelp,
        child: Obx(
              () => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ===== Contact options =====
              const Text(
                'Contact us',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.chat_bubble_outline),
                      title: const Text('Chat with support'),
                      subtitle: const Text('Get help in real-time'),
                      onTap: () {
                        // TODO: support chat page
                      },
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.email_outlined),
                      title: const Text('Email support'),
                      subtitle: Text(controller.supportEmail.value),
                      onTap: () {
                        // TODO: open email intent
                      },
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.call_outlined),
                      title: const Text('Call support'),
                      subtitle: Text(controller.supportPhone.value),
                      onTap: () {
                        // TODO: phone call / dialer
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ===== Last ticket =====
              const Text(
                'Recent ticket',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(Icons.receipt_long_outlined),
                  title: Text('Ticket ID: ${controller.lastTicketId.value}'),
                  subtitle: const Text('Tap to view details'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // TODO: ticket detail page
                  },
                ),
              ),

              const SizedBox(height: 16),

              // ===== FAQs =====
              const Text(
                'FAQs',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),

              ...List.generate(controller.faqs.length, (index) {
                final faq = controller.faqs[index];
                final isExpanded =
                    controller.expandedIndex.value == index;

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => controller.toggleFaq(index),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  faq.question,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Icon(
                                isExpanded
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                              ),
                            ],
                          ),
                          if (isExpanded) ...[
                            const SizedBox(height: 8),
                            Text(
                              faq.answer,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 24),
              const Text(
                'If you cannot find the answer here, please contact support via chat or phone.',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
