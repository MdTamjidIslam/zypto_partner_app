import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/menue_model.dart';
import '../controllers/menu_page_controller.dart';
import 'menu_detail.dart';



class MenuPageView extends GetView<MenuPageController> {
  const MenuPageView({super.key});

  void _openAddItemSheet(BuildContext context) {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final available = true.obs;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 16,
            left: 16,
            right: 16,
          ),
          child: Obx(
                () => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const Text(
                  'Add Menu Item',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Item name',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(
                    labelText: 'Price (৳)',
                  ),
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Available'),
                  value: available.value,
                  onChanged: (val) => available.value = val,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      final name = nameController.text.trim();
                      final priceText = priceController.text.trim();
                      final price = double.tryParse(priceText);

                      if (name.isEmpty || price == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Please enter valid name and price'),
                          ),
                        );
                        return;
                      }

                      controller.addItem(
                        MenuItemModel(
                          name: name,
                          price: price,
                          isAvailable: available.value,
                        ),
                      );

                      Get.back();
                    },
                    child: const Text('Save'),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    if (!Get.isRegistered<MenuPageController>()) {
      Get.put<MenuPageController>(MenuPageController());
    }


    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          // IconButton(
          //   onPressed: () => _openAddItemSheet(context),
          //   icon: const Icon(Icons.add),
          //   tooltip: 'Add item',
          // ),
        ],
      ),
      body: Obx(
            () {
          final items = controller.items;
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '৳${item.price.toStringAsFixed(0)} • '
                        '${item.isAvailable ? "Available" : "Unavailable"}',
                  ),
                  trailing: Switch(
                    value: item.isAvailable,
                    onChanged: (_) =>
                        controller.toggleAvailability(index),
                  ),
                  onTap: () {

                    Get.to(MenuDetailView(item: item));

                    // TODO: Edit item page
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddItemSheet(context),
        label: const Text('Add Item'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
