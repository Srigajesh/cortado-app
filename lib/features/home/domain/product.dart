import '../../../core/widgets/cropped_image.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.image,
    required this.crop,
  });

  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String image;
  final ImageCrop crop;
}

/// A past order shown in "Your usual".
class ReorderItem {
  const ReorderItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.total,
    required this.image,
    required this.crop,
  });

  final String id;
  final String name;
  final String subtitle;
  final double total;
  final String image;
  final ImageCrop crop;
}

enum HomeTab { popular, quickReorder }
