import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Cart quantities keyed by product id.
class CartController extends Notifier<Map<String, int>> {
  @override
  Map<String, int> build() => const {};

  void add(String id) => state = {...state, id: (state[id] ?? 0) + 1};
  void clear() => state = const {};
}

final cartProvider = NotifierProvider<CartController, Map<String, int>>(
  CartController.new,
);

final cartCountProvider = Provider<int>(
  (ref) => ref.watch(cartProvider).values.fold(0, (a, b) => a + b),
);
