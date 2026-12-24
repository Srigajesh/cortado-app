import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../home/data/menu_repository.dart';
import '../../home/domain/product.dart';

/// Selected category tile; null shows the default "Brewing Products" section.
class MenuCategoryController extends Notifier<ProductCategory?> {
  @override
  ProductCategory? build() => null;

  /// Tapping the active tile again clears the filter.
  void select(ProductCategory c) => state = state == c ? null : c;
  void clear() => state = null;
}

final menuCategoryProvider =
    NotifierProvider<MenuCategoryController, ProductCategory?>(
      MenuCategoryController.new,
    );

enum MenuSort { popular, priceLow, priceHigh, name }

class MenuSortController extends Notifier<MenuSort> {
  @override
  MenuSort build() => MenuSort.popular;
  void set(MenuSort s) => state = s;
}

final menuSortProvider = NotifierProvider<MenuSortController, MenuSort>(
  MenuSortController.new,
);

class MenuQueryController extends Notifier<String> {
  @override
  String build() => '';
  void set(String q) => state = q;
}

final menuQueryProvider = NotifierProvider<MenuQueryController, String>(
  MenuQueryController.new,
);

/// Products shown in the grid: category (or merch by default), filtered by the
/// search text — which searches the whole catalog — then sorted.
final menuItemsProvider = Provider<List<Product>>((ref) {
  final repo = ref.watch(menuRepositoryProvider);
  final category = ref.watch(menuCategoryProvider);
  final query = ref.watch(menuQueryProvider).trim().toLowerCase();
  final sort = ref.watch(menuSortProvider);

  var items = query.isNotEmpty
      ? repo.all().where((p) => p.name.toLowerCase().contains(query)).toList()
      : repo
            .all()
            .where((p) => p.category == (category ?? ProductCategory.merch))
            .toList();

  switch (sort) {
    case MenuSort.popular:
      break;
    case MenuSort.priceLow:
      items.sort((a, b) => a.price.compareTo(b.price));
    case MenuSort.priceHigh:
      items.sort((a, b) => b.price.compareTo(a.price));
    case MenuSort.name:
      items.sort((a, b) => a.name.compareTo(b.name));
  }
  return items;
});
