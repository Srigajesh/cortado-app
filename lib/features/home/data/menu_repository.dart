import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../domain/product.dart';

abstract interface class MenuRepository {
  /// Iced drinks (Home → Popular).
  List<Product> popular();

  /// Hot drinks (Home → Quick Reorder).
  List<Product> quickReorder();

  /// Sweets.
  List<Product> sweets();

  /// Brewing gear & mugs (Menu → Brewing Products).
  List<Product> merch();

  /// Coffee beans (250 g bags).
  List<Product> beans();

  /// Whole catalog (menu search).
  List<Product> all();
  ReorderItem usual();
}

/// Menu built from the photos in assets/images/products (names = file names).
class FakeMenuRepository implements MenuRepository {
  static Product _p(
    String slug,
    String name,
    String subtitle,
    double price,
    ProductCategory category,
  ) => Product(
    id: slug,
    name: name,
    subtitle: subtitle,
    price: price,
    image: AppAssets.product(slug),
    category: category,
  );

  // Ice boxes: take-away packs of iced coffee (photos reused from iced drinks).
  late final _iceBoxes = [
    for (final (slug, name, sub, price) in const [
      ('ice_latte', 'Iced Latte Box', '4 cups · serves 4', 14.0),
      ('cold_brew', 'Cold Brew Box', '1 L jug · serves 4', 12.0),
      ('ice_spanish', 'Spanish Latte Box', '4 cups · serves 4', 16.0),
      ('ice_americano', 'Americano Box', '4 cups · serves 4', 11.0),
      ('iced_matcha', 'Matcha Box', '4 cups · serves 4', 18.0),
    ])
      _p(
        slug,
        name,
        sub,
        price,
        ProductCategory.iceBox,
      ).copyWith(id: 'box_$slug'),
  ];

  // Iced drinks — (slug, display name)
  late final _iced = [
    for (final (slug, name) in const [
      ('ice_spanish', 'Ice Spanish'),
      ('ice_salted_caramel', 'Ice Salted Caramel'),
      ('black_berry', 'Black Berry'),
      ('red_berry', 'Red Berry'),
      ('mix_berries', 'Mix Berries'),
      ('ice_latte', 'Ice Latte'),
      ('ice_americano', 'Ice Americano'),
      ('ice_shaken', 'Ice Shaken'),
      ('cold_brew', 'Cold Brew'),
      ('nitro_cold_brew', 'Nitro Cold Brew'),
      ('nitro_ice_tea', 'Nitro Ice Tea'),
      ('iced_matcha', 'Iced Matcha'),
      ('matcha_frappe', 'Matcha Frappe'),
      ('berry_matcha_frappe', 'Berry Matcha Frappe'),
      ('rose_frappe', 'Rose Frappe'),
      ('mango', 'Mango'),
      ('lemon_w_mint', 'Lemon W Mint'),
      ('signature', 'Signature'),
    ])
      _p(slug, name, 'Iced Drink', 5.2, ProductCategory.cold),
  ];

  // Hot drinks, grouped by cup size on the menu (S / M / L).
  late final _hot = [
    for (final (slug, name, size, price) in const [
      ('solo_espresso', 'Solo Espresso', 'Small', 2.5),
      ('d_espresso', 'D Espresso', 'Small', 3.0),
      ('piccolo', 'Piccolo', 'Small', 3.2),
      ('cortado', 'Cortado', 'Small', 3.5),
      ('over', 'Over', 'Small', 3.8),
      ('flat_white', 'Flat White', 'Medium', 4.0),
      ('cappuccino', 'Cappuccino', 'Medium', 4.0),
      ('hot_americano', 'Hot Americano', 'Medium', 3.5),
      ('hot_v60', 'Hot V60', 'Medium', 4.5),
      ('double_over', 'Double Over', 'Medium', 4.5),
      ('latte', 'Latte', 'Large', 4.3),
      ('hot_spanish_latte', 'Hot Spanish Latte', 'Large', 4.8),
      ('hot_salted_caramel', 'Hot Salted Caramel', 'Large', 4.8),
      ('hot_white_mocha', 'Hot White Mocha', 'Large', 4.8),
      ('hot_matcha', 'Hot Matcha', 'Large', 4.8),
      ('big_hot_americano', 'Big Hot Americano', 'Large', 4.2),
      ('ice_v60', 'Ice V60', 'Large', 4.8),
    ])
      _p(slug, name, '$size · Hot Drink', price, ProductCategory.hot),
  ];

  late final _sweets = [
    for (final (slug, name) in const [
      ('cheesecake', 'Cheesecake'),
      ('san_sabastian', 'San Sabastian'),
      ('carrot_cake', 'Carrot Cake'),
      ('babka', 'Babka'),
      ('cookies', 'Cookies'),
      ('afogatto', 'Afogatto'),
    ])
      _p(slug, name, 'Sweet', 3.5, ProductCategory.sweets),
  ];

  late final _merch = [
    for (final (slug, name, sub, price) in const [
      ('manual_coffee_grinder', 'Manual Coffee Grinder', '', 20.2),
      ('coffee_cup_wood', 'Coffee Cup', 'Wooden Textured', 5.2),
      ('drink_mug_white', 'Drink Mug', 'White Coloured', 5.2),
      ('brewer_set', 'Brewer Set', 'Transparent Brewer', 5.2),
      ('scale_basic', 'Scale Basic', 'Black Coloured', 5.2),
      ('drink_mug_grey', 'Drink Mug', 'Gary Coloured', 5.2),
      ('paper_filter', 'Paper Filter', 'Pack of 100', 3.5),
      ('suite_case', 'Brewing Suite Case', 'Full travel kit', 45.0),
      ('nanofoamer_lithium', 'NanoFoamer Lithium', 'Handheld frother', 12.0),
      ('nanofoamer_pro', 'NanoFoamer Pro', 'Milk frother', 24.0),
      ('dosing_cup', 'Subscale Dosing Cup', 'Black Coloured', 8.0),
    ])
      _p(slug, name, sub, price, ProductCategory.merch),
  ];

  late final _beans = [
    for (final (slug, name, origin) in const [
      ('beans_bela_vista', 'Bela Vista', 'Brazil'),
      ('beans_duranzo', 'Durazno', 'Guatemala'),
      ('beans_elchorro', 'El Chorro', 'Guatemala'),
      ('beans_eljardin', 'El Jardin', 'Costa Rica'),
      ('beans_hambela', 'Hambela', 'Ethiopia'),
      ('beans_limu', 'Limu', 'Ethiopia'),
      ('beans_musha', 'Musha', 'Rwanda'),
      ('beans_san_isidro', 'San Isidro', 'Premium'),
      ('beans_tamara', 'Tamara', 'Colombia'),
      ('beans_italian_blend', 'Italian Blend', 'House blend'),
      ('beans_decaf_italian_blend', 'Decaf Italian Blend', 'House blend'),
    ])
      _p(slug, name, '$origin · 250 g', 9.5, ProductCategory.beans),
  ];

  @override
  List<Product> merch() => _merch;

  @override
  List<Product> beans() => _beans;

  @override
  List<Product> all() => [
    ..._iced,
    ..._iceBoxes,
    ..._hot,
    ..._sweets,
    ..._merch,
    ..._beans,
  ];

  @override
  List<Product> popular() => _iced;

  @override
  List<Product> quickReorder() => _hot;

  @override
  List<Product> sweets() => _sweets;

  @override
  ReorderItem usual() => ReorderItem(
    id: 'hot_spanish_latte',
    name: 'Spanish Latte',
    subtitle: 'Double Espresso · 3 items',
    total: 16,
    image: AppAssets.product('hot_spanish_latte'),
  );
}

final menuRepositoryProvider = Provider<MenuRepository>(
  (_) => FakeMenuRepository(),
);
