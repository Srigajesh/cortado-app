/// Menu section a product belongs to.
enum ProductCategory { cold, iceBox, hot, sweets, merch, beans }

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.image,
    required this.category,
  });

  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String image;
  final ProductCategory category;

  Product copyWith({String? id}) => Product(
    id: id ?? this.id,
    name: name,
    subtitle: subtitle,
    price: price,
    image: image,
    category: category,
  );

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// A past order shown in "Your usual".
class ReorderItem {
  const ReorderItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.total,
    required this.image,
  });

  final String id;
  final String name;
  final String subtitle;
  final double total;
  final String image;
}

enum HomeTab { popular, quickReorder }
