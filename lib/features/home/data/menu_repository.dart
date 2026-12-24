import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/cropped_image.dart';
import '../domain/product.dart';

abstract interface class MenuRepository {
  List<Product> popular();
  List<Product> quickReorder();
  ReorderItem usual();
}

class FakeMenuRepository implements MenuRepository {
  static ImageCrop _crop(double top) =>
      ImageCrop(width: 215.26, height: 168.56, left: -57.59, top: top);

  late final _iceSpanish = Product(
    id: 'ice-spanish',
    name: 'Ice Spanish',
    subtitle: 'Double Expresso',
    price: 5.2,
    image: AppAssets.prodIceSpanish,
    crop: _crop(-49.63),
  );
  late final _saltedCaramel = Product(
    id: 'ice-salted-caramel',
    name: 'Ice Salted Caramel',
    subtitle: 'Double Expresso',
    price: 5.2,
    image: AppAssets.prodSaltedCaramel,
    crop: _crop(-34.52),
  );
  late final _blackBerry = Product(
    id: 'black-berry',
    name: 'Black Berry',
    subtitle: 'Double Expresso',
    price: 5.2,
    image: AppAssets.prodBlackBerry,
    crop: _crop(-35.46),
  );

  @override
  List<Product> popular() => [_iceSpanish, _saltedCaramel, _blackBerry];

  @override
  List<Product> quickReorder() => [_blackBerry, _iceSpanish, _saltedCaramel];

  @override
  ReorderItem usual() => const ReorderItem(
    id: 'spanish-latte',
    name: 'Spanish Latte',
    subtitle: 'Double Espresso · 3 items',
    total: 16,
    image: AppAssets.reorderLatte,
    crop: ImageCrop(width: 100, height: 219.85, top: -45.27),
  );
}

final menuRepositoryProvider = Provider<MenuRepository>(
  (_) => FakeMenuRepository(),
);
