import '../../cart/domain/cart_models.dart';

enum OrderStatus { pending, completed, cancelled }

class Order {
  const Order({
    required this.id,
    required this.cafeName,
    required this.total,
    required this.placedAt,
    required this.status,
    required this.points,
    required this.lines,
  });

  final String id;
  final String cafeName;
  final double total;
  final DateTime placedAt;
  final OrderStatus status;
  final int points;
  final List<CartLine> lines;

  int get itemCount => lines.fold(0, (a, l) => a + l.qty);

  Order withStatus(OrderStatus s) => Order(
    id: id,
    cafeName: cafeName,
    total: total,
    placedAt: placedAt,
    status: s,
    points: points,
    lines: lines,
  );
}
