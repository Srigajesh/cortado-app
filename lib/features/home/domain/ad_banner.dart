import 'package:material_ui/material_ui.dart';

import 'product.dart';

/// One promotional slide on the Home carousel.
class AdBanner {
  const AdBanner({
    required this.id,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.image,
    required this.background,
    required this.foreground,
    required this.ctaFill,
    this.category,
  });

  final String id;
  final String eyebrow;
  final String title;
  final String subtitle;
  final String cta;

  /// Product artwork shot on white; it is multiplied onto [background].
  final String image;
  final Color background;
  final Color foreground;
  final Color ctaFill;

  /// Menu category opened by the CTA (null = Brewing Products).
  final ProductCategory? category;
}
