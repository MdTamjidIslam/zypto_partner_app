import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/menue_model.dart';

class MenuDetailView extends StatelessWidget {
  final MenuItemModel item;

  // 🔹 GetX state (no external controller)
  final RxBool isEditing = false.obs;
  late final RxBool available;
  final RxList<String> images = <String>[].obs;

  // text controllers
  late final TextEditingController nameC;
  late final TextEditingController priceC;
  late final TextEditingController descC;


  // carousel controller
  final PageController pageController = PageController();
  final RxInt currentIndex = 0.obs;

  MenuDetailView({
    super.key,
    required this.item,
  }) {
    nameC = TextEditingController(text: item.name);
    priceC = TextEditingController(text: item.price.toStringAsFixed(0));
    descC = TextEditingController(text: item.description);
    available = item.isAvailable.obs;

    // images init – jodi item.images khali hoye thake, imageUrl theke ekta banabo
    final initialImages = <String>[];
    if (item.images.isNotEmpty) {
      initialImages.addAll(item.images);
    } else if (item.imageUrl.isNotEmpty) {
      initialImages.add(item.imageUrl);
    }
    images.value = initialImages.obs;
  }

  void _toggleEdit() {
    isEditing.value = !isEditing.value;
  }

  void _editImage(BuildContext context, int index) {
    if (!isEditing.value) return;

    final controller = TextEditingController(text: images[index]);
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Edit Image URL'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Image URL',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final url = controller.text.trim();
                if (url.isNotEmpty) {
                  images[index] = url;
                }
                Get.back();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _deleteImage(int index) {
    if (!isEditing.value) return;
    if (images.isEmpty) return;
    images.removeAt(index);
    if (currentIndex.value >= images.length) {
      currentIndex.value = images.isEmpty ? 0 : images.length - 1;
    }
  }






   // already ache
  final ImagePicker _picker = ImagePicker();    // class level e thakle valo

  void _addImage(BuildContext context) async {
    if (!isEditing.value) return;

    // 🔹 gallery theke image pick
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80, // optional: compress
    );

    if (picked == null) return; // user cancel

    // local file path store korlam
    images.add(picked.path);
    currentIndex.value = images.length - 1;
  }







  void _save() {
    if (!isEditing.value) return;

    final name = nameC.text.trim();
    final price = double.tryParse(priceC.text.trim());
    final desc = descC.text.trim();

    if (name.isEmpty || price == null) {
      Get.showSnackbar(
        const GetSnackBar(
          message: 'Please enter valid name and price',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final updated = item.copyWith(
      name: name,
      price: price,
      description: desc,
      isAvailable: available.value,
      images: images.toList(),
      // fallback single image field er jonno
      imageUrl: images.isNotEmpty ? images.first : '',
    );

    Get.back<MenuItemModel>(result: updated);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        appBar: AppBar(
          title: Text(nameC.text.isEmpty ? item.name : nameC.text),
          actions: [
            IconButton(
              onPressed: _toggleEdit,
              icon: Icon(isEditing.value ? Icons.close : Icons.edit),
              tooltip: isEditing.value ? 'Cancel edit' : 'Edit',
            ),
            IconButton(
              onPressed: isEditing.value ? _save : null,
              icon: const Icon(Icons.save),
              tooltip: 'Save',
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 🔹 IMAGE CAROUSEL
              SizedBox(
                height: 220,
                child: images.isEmpty
                    ? Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text('No images'),
                  ),
                )
                    : Stack(
                  children: [
                    PageView.builder(
                      controller: pageController,
                      itemCount: images.length,
                      onPageChanged: (i) => currentIndex.value = i,
                      itemBuilder: (context, index) {
                        final url = images[index];
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            url,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.grey.shade300,
                              child: const Icon(
                                Icons.broken_image,
                                size: 40,
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    // 🔸 per-image edit/delete overlay (only in edit mode)
                    if (isEditing.value)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Row(
                          children: [
                            IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor:
                                Colors.black.withOpacity(0.45),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.edit),
                              onPressed: () => _editImage(
                                context,
                                currentIndex.value,
                              ),
                            ),
                            const SizedBox(width: 4),
                            IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor:
                                Colors.black.withOpacity(0.45),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.delete),
                              onPressed: () =>
                                  _deleteImage(currentIndex.value),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // 🔸 dots indicator + add image button
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (images.isNotEmpty)
                    Row(
                      children: List.generate(
                        images.length,
                            (i) => Obx(
                              () => Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 3, vertical: 8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: currentIndex.value == i
                                  ? Colors.orange
                                  : Colors.grey.shade400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (isEditing.value) ...[
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () => _addImage(context),
                      icon: const Icon(Icons.add_photo_alternate),
                      label: const Text('Add image'),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 16),

              // 🔹 Info fields
              TextField(
                controller: nameC,
                readOnly: !isEditing.value,
                decoration: const InputDecoration(
                  labelText: 'Item name',
                ),
              ),
              const SizedBox(height: 8),

              TextField(
                controller: priceC,
                readOnly: !isEditing.value,
                decoration: const InputDecoration(
                  labelText: 'Price (৳)',
                ),
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),

              TextField(
                controller: descC,
                readOnly: !isEditing.value,
                decoration: const InputDecoration(
                  labelText: 'Description',
                ),
                maxLines: 3,
              ),

              const SizedBox(height: 8),

              SwitchListTile(
                title: const Text('Available'),
                value: available.value,
                onChanged: isEditing.value
                    ? (v) => available.value = v
                    : null,
              ),

              const SizedBox(height: 16),
              if (!isEditing.value)
                const Text(
                  'Tap the edit button in the top-right to modify this item and its images.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
