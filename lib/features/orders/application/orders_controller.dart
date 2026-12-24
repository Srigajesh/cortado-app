import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../cart/domain/cart_models.dart';
import '../domain/order.dart';

/// Order history (newest first). New accounts start with none.
class OrdersController extends Notifier<List<Order>> {
  int _seq = 162432;

  @override
  List<Order> build() => const [];

  Order place({required String cafeName, required CartState cart}) {
    final order = Order(
      id: '#${_seq++}',
      cafeName: cafeName,
      total: cart.total,
      placedAt: DateTime.now(),
      status: OrderStatus.pending,
      points: cart.points,
      lines: cart.lines,
    );
    state = [order, ...state];
    return order;
  }

  void cancel(String id) => state = [
    for (final o in state) o.id == id ? o.withStatus(OrderStatus.cancelled) : o,
  ];

  void clear() => state = const [];
}

final ordersProvider = NotifierProvider<OrdersController, List<Order>>(
  OrdersController.new,
);
