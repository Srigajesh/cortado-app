import '../../home/domain/product.dart';

/// One selectable choice inside an [OptionGroup]; [delta] is added to the price.
class ProductOption {
  const ProductOption(this.label, [this.delta = 0]);
  final String label;
  final double delta;
}

class OptionGroup {
  const OptionGroup({
    required this.id,
    required this.title,
    required this.options,
    this.multi = false,
  });
  final String id, title;
  final List<ProductOption> options;
  final bool multi;
}

const _size = OptionGroup(
  id: 'size',
  title: 'Size',
  options: [
    ProductOption('Small'),
    ProductOption('Medium', 0.4),
    ProductOption('Large', 0.8),
  ],
);
const _milk = OptionGroup(
  id: 'milk',
  title: 'Milk',
  options: [
    ProductOption('Whole'),
    ProductOption('Skim'),
    ProductOption('Oat', 0.3),
    ProductOption('Almond', 0.3),
  ],
);
const _extras = OptionGroup(
  id: 'extras',
  title: 'Extras',
  multi: true,
  options: [
    ProductOption('Extra shot', 0.5),
    ProductOption('Vanilla', 0.3),
    ProductOption('Caramel', 0.3),
  ],
);
const _grind = OptionGroup(
  id: 'grind',
  title: 'Grind',
  options: [
    ProductOption('Whole bean'),
    ProductOption('Espresso'),
    ProductOption('Filter'),
    ProductOption('French press'),
  ],
);

const _pack = OptionGroup(
  id: 'pack',
  title: 'Pack size',
  options: [
    ProductOption('4 cups'),
    ProductOption('6 cups', 5),
    ProductOption('8 cups', 9),
  ],
);
const _ice = OptionGroup(
  id: 'ice',
  title: 'Ice',
  options: [
    ProductOption('Regular ice'),
    ProductOption('Less ice'),
    ProductOption('Ice on the side'),
  ],
);
const _sweet = OptionGroup(
  id: 'sweet',
  title: 'Sweetness',
  options: [
    ProductOption('Regular'),
    ProductOption('Less sweet'),
    ProductOption('No sugar'),
  ],
);

/// Option groups offered for a product, by category.
List<OptionGroup> optionsFor(Product p) => switch (p.category) {
  ProductCategory.cold || ProductCategory.hot => const [_size, _milk, _extras],
  ProductCategory.beans => const [_grind],
  ProductCategory.iceBox => const [_pack, _ice, _sweet],
  _ => const [],
};

/// Short marketing blurb per category (placeholder copy).
String descriptionFor(Product p) => switch (p.category) {
  ProductCategory.iceBox => 'Take-away pack of our iced coffee, chilled and sealed — ready to share. Choose pack size, ice and sweetness.',
  ProductCategory.cold => 'Freshly prepared and served over ice. Customise the size, milk and extras to your taste.',
  ProductCategory.hot =>
    'Brewed to order with our house-roasted beans and served piping hot.',
  ProductCategory.sweets =>
    'Baked fresh every morning in our kitchen. Perfect alongside your coffee.',
  ProductCategory.merch =>
    'Official Cortado merchandise — a little piece of the café to take home.',
  ProductCategory.beans => 'Whole beans roasted in small batches. Choose the grind that suits your brewer.',
};
