



import 'package:get/get.dart';

import '../../../data/menue_model.dart';


class MenuPageController extends GetxController {
  final items = <MenuItemModel>[
    MenuItemModel(
      name: 'Chicken Burger',
      price: 220,
      isAvailable: true,
      imageUrl: 'https://via.placeholder.com/80x80.png?text=Burger',
      description: 'Juicy chicken patty, lettuce, mayo, toasted bun.',
      rating: 4.5,
    ),
    MenuItemModel(
      name: 'Beef Pizza (Medium)',
      price: 650,
      isAvailable: true,
      imageUrl: 'https://via.placeholder.com/80x80.png?text=Pizza',
      description: 'Medium size beef pizza with cheese and veggies.',
      rating: 4.7,
    ),
    MenuItemModel(
      name: 'French Fries',
      price: 120,
      isAvailable: false,
      imageUrl: 'https://via.placeholder.com/80x80.png?text=Fries',
      description: 'Crispy golden fries with salt.',
      rating: 4.2,
    ),
  ].obs;

  void addItem(MenuItemModel item) {
    items.add(item);
  }

  void toggleAvailability(int index) {
    items[index] = items[index]
        .copyWith(isAvailable: !items[index].isAvailable);
  }

  void updateItem(int index, MenuItemModel newItem) {
    items[index] = newItem;
  }
}
