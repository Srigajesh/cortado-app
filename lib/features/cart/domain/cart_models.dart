import '../../../core/widgets/cropped_image.dart';

enum OrderType {
  takeAway(
    'Take Away',
    'Pick Up at Store',
    'Ready when you are — skip the wait.',
  ),
  dineIn('Dine In', 'Eat at the Café', 'Grab a table, we’ll bring it over.'),
  carPickup(
    'Car Pickup',
    'We Bring It to Your Car',
    'Let us know when you arrive.',
  ),
  delivery(
    'Delivery',
    'Delivered to Your Door',
    'Hot and fresh, wherever you are.',
  );

  const OrderType(this.label, this.title, this.subtitle);
  final String label, title, subtitle;
}

enum PayMethod { wallet, applePay, card }

class SavedCard {
  const SavedCard({
    required this.id,
    required this.number,
    required this.holder,
    required this.expiry,
  });
  final String id, number, holder, expiry;
}

class CartLine {
  const CartLine({
    required this.id,
    required this.name,
    required this.unitPrice,
    required this.image,
    this.crop,
    this.qty = 1,
  });

  final String id;
  final String name;
  final double unitPrice;
  final String image;
  final ImageCrop? crop;
  final int qty;

  double get total => unitPrice * qty;
  CartLine withQty(int q) => CartLine(
    id: id,
    name: name,
    unitPrice: unitPrice,
    image: image,
    crop: crop,
    qty: q,
  );
}

class CartState {
  const CartState({
    this.lines = const [],
    this.note = '',
    this.orderType = OrderType.takeAway,
    this.promoCode,
    this.pay = PayMethod.wallet,
    this.cardId,
  });

  static const double taxRate = 0.10;
  static const double promoRate = 0.10;
  static const String validPromo = 'CORTADO10';

  final List<CartLine> lines;
  final String note;
  final OrderType orderType;
  final String? promoCode;
  final PayMethod pay;
  final String? cardId;

  bool get isEmpty => lines.isEmpty;
  int get itemCount => lines.fold(0, (a, l) => a + l.qty);
  double get subtotal => lines.fold(0, (a, l) => a + l.total);
  double get discount => promoCode == null ? 0 : subtotal * promoRate;
  double get tax => (subtotal - discount) * taxRate;
  double get total => subtotal - discount + tax;
  int get points => total.floor();

  CartState copyWith({
    List<CartLine>? lines,
    String? note,
    OrderType? orderType,
    String? Function()? promoCode,
    PayMethod? pay,
    String? Function()? cardId,
  }) => CartState(
    lines: lines ?? this.lines,
    note: note ?? this.note,
    orderType: orderType ?? this.orderType,
    promoCode: promoCode != null ? promoCode() : this.promoCode,
    pay: pay ?? this.pay,
    cardId: cardId != null ? cardId() : this.cardId,
  );
}
