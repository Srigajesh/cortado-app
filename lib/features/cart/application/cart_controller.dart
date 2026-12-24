import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../branches/application/branches_controller.dart';
import '../../home/domain/product.dart';
import '../../orders/application/orders_controller.dart';
import '../../orders/domain/order.dart';
import '../domain/cart_models.dart';

class CartController extends Notifier<CartState> {
  @override
  CartState build() => const CartState();

  void addProduct(Product p) => addLine(
    CartLine(
      id: p.id,
      name: p.name,
      unitPrice: p.price,
      image: p.image,
      crop: p.crop,
    ),
  );

  void addReorder(ReorderItem r) => addLine(
    CartLine(
      id: r.id,
      name: r.name,
      unitPrice: r.total,
      image: r.image,
      crop: r.crop,
    ),
  );

  /// Adds a line, merging quantities when the item is already in the cart.
  void addLine(CartLine line) {
    final i = state.lines.indexWhere((l) => l.id == line.id);
    final lines = [...state.lines];
    if (i >= 0) {
      lines[i] = lines[i].withQty(lines[i].qty + line.qty);
    } else {
      lines.add(line);
    }
    state = state.copyWith(lines: lines);
  }

  void setQty(String id, int qty) => state = state.copyWith(
    lines: [for (final l in state.lines) l.id == id ? l.withQty(qty) : l],
  );

  /// Removes a line; returns its index so it can be restored (undo).
  int remove(String id) {
    final i = state.lines.indexWhere((l) => l.id == id);
    if (i >= 0) {
      state = state.copyWith(lines: [...state.lines]..removeAt(i));
    }
    return i;
  }

  void restore(CartLine line, int index) {
    final lines = [...state.lines];
    lines.insert(index.clamp(0, lines.length), line);
    state = state.copyWith(lines: lines);
  }

  void setNote(String v) => state = state.copyWith(note: v);
  void setOrderType(OrderType t) => state = state.copyWith(orderType: t);

  /// Applies a promo code; returns whether it was valid.
  bool applyPromo(String code) {
    final ok = code.trim().toUpperCase() == CartState.validPromo;
    if (ok) state = state.copyWith(promoCode: () => CartState.validPromo);
    return ok;
  }

  void clearPromo() => state = state.copyWith(promoCode: () => null);

  void selectPayment(PayMethod m, {String? cardId}) =>
      state = state.copyWith(pay: m, cardId: () => cardId);

  /// Places the order at the selected café and empties the cart.
  Order? checkout() {
    if (state.isEmpty) return null;
    final order = ref
        .read(ordersProvider.notifier)
        .place(cafeName: ref.read(selectedCafeProvider).name, cart: state);
    state = const CartState();
    return order;
  }

  void clear() => state = const CartState();
}

final cartProvider = NotifierProvider<CartController, CartState>(
  CartController.new,
);

final cartCountProvider = Provider<int>(
  (ref) => ref.watch(cartProvider).itemCount,
);
