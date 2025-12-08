


import 'package:get/get.dart';

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});
}

class HelpSupportController extends GetxController {
  final lastTicketId = '#SUP-20251123'.obs;
  final supportEmail = 'support@yourrestaurant.com'.obs;
  final supportPhone = '+8801XXXXXXXXX'.obs;

  final faqs = <FAQItem>[
    FAQItem(
      question: 'How do I contact support?',
      answer:
      'You can contact us via in-app chat, email or phone for urgent issues.',
    ),
    FAQItem(
      question: 'How are payouts processed?',
      answer:
      'Payouts are usually processed within 2–3 working days after request.',
    ),
    FAQItem(
      question: 'What if I need to cancel an order?',
      answer:
      'Please inform the customer through the app and select a valid cancellation reason.',
    ),
    FAQItem(
      question: 'How to update my restaurant details?',
      answer:
      'You can update basic details in Profile & Documents. For critical changes, contact support.',
    ),
  ].obs;

  final expandedIndex = (-1).obs;

  void toggleFaq(int index) {
    if (expandedIndex.value == index) {
      expandedIndex.value = -1;
    } else {
      expandedIndex.value = index;
    }
  }

  Future<void> refreshHelp() async {
    // TODO: backend theke latest ticket / faq load korba
    await Future.delayed(const Duration(milliseconds: 600));
  }
}
