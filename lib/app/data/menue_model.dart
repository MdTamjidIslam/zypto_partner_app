


class MenuItemModel {
  final String name;
  final double price;
  final bool isAvailable;

  /// আগের single image এর জন্য
  final String imageUrl;

  /// 🔥 multiple images
  final List<String> images;

  final String description;
  final double rating;

  MenuItemModel({
    required this.name,
    required this.price,
    required this.isAvailable,
    this.imageUrl = '',
    this.images = const [],
    this.description = '',
    this.rating = 0.0,
  });

  MenuItemModel copyWith({
    String? name,
    double? price,
    bool? isAvailable,
    String? imageUrl,
    List<String>? images,
    String? description,
    double? rating,
  }) {
    return MenuItemModel(
      name: name ?? this.name,
      price: price ?? this.price,
      isAvailable: isAvailable ?? this.isAvailable,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      description: description ?? this.description,
      rating: rating ?? this.rating,
    );
  }
}
