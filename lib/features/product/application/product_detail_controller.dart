import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../home/domain/product.dart';
import '../domain/product_options.dart';

class ProductDetailState {
  const ProductDetailState({
    required this.product,
    required this.groups,
    required this.picked,
    this.qty = 1,
  });

  final Product product;
  final List<OptionGroup> groups;

  /// Selected option labels per group id.
  final Map<String, Set<String>> picked;
  final int qty;

  Iterable<ProductOption> get _chosen sync* {
    for (final g in groups) {
      for (final o in g.options) {
        if (picked[g.id]?.contains(o.label) ?? false) yield o;
      }
    }
  }

  double get unitPrice =>
      product.price + _chosen.fold(0.0, (a, o) => a + o.delta);
  double get total => unitPrice * qty;

  /// e.g. "Large · Oat · Extra shot" – empty when nothing is configurable.
  String get summary => _chosen.map((o) => o.label).join(' · ');

  /// Cart line id: distinct configurations never merge.
  String get lineId => summary.isEmpty ? product.id : '${product.id}|$summary';

  ProductDetailState copyWith({Map<String, Set<String>>? picked, int? qty}) =>
      ProductDetailState(
        product: product,
        groups: groups,
        picked: picked ?? this.picked,
        qty: qty ?? this.qty,
      );
}

class ProductDetailController extends Notifier<ProductDetailState> {
  ProductDetailController(this.product);
  final Product product;

  @override
  ProductDetailState build() {
    final groups = optionsFor(product);
    return ProductDetailState(
      product: product,
      groups: groups,
      // Single-choice groups start on their first (free) option.
      picked: {
        for (final g in groups)
          g.id: g.multi ? <String>{} : {g.options.first.label},
      },
    );
  }

  void toggle(OptionGroup g, ProductOption o) {
    final cur = {...?state.picked[g.id]};
    if (g.multi) {
      cur.contains(o.label) ? cur.remove(o.label) : cur.add(o.label);
    } else {
      cur
        ..clear()
        ..add(o.label);
    }
    state = state.copyWith(picked: {...state.picked, g.id: cur});
  }

  void setQty(int q) => state = state.copyWith(qty: q.clamp(1, 20));
}

final productDetailProvider = NotifierProvider.autoDispose
    .family<ProductDetailController, ProductDetailState, Product>(
      ProductDetailController.new,
    );
