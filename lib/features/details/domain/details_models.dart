/// A saved delivery address.
class Address {
  const Address({
    required this.id,
    required this.label,
    required this.area,
    required this.block,
    required this.road,
    required this.building,
    this.flat = '',
    this.notes = '',
  });
  final String id, label, area, block, road, building, flat, notes;

  String get line1 => 'Building $building, Road $road, Block $block';
  String get line2 => flat.isEmpty ? area : 'Flat $flat · $area';
}

/// A saved car for car-pickup orders.
class Car {
  const Car({
    required this.id,
    required this.make,
    required this.model,
    required this.color,
    required this.plate,
  });
  final String id, make, model, color, plate;

  String get title => '$make $model';
  String get subtitle => '$color · $plate';
}

class GiftCard {
  const GiftCard({
    required this.id,
    required this.code,
    required this.balance,
    this.from = '',
  });
  final String id, code, from;
  final double balance;
}

/// Saved collection of items with one selected entry.
class Book<T> {
  const Book(this.items, [this.selectedId]);
  final List<T> items;
  final String? selectedId;
}

/// Per-order choices made on the details screens.
class OrderDetails {
  const OrderDetails({
    this.slot = asap,
    this.collector = '',
    this.guests = 2,
    this.indoor = true,
    this.leaveAtDoor = false,
    this.instructions = '',
  });

  static const String asap = 'ASAP';

  /// "ASAP" or a time label such as "13:30".
  final String slot;
  final String collector, instructions;
  final int guests;
  final bool indoor, leaveAtDoor;

  OrderDetails copyWith({
    String? slot,
    String? collector,
    int? guests,
    bool? indoor,
    bool? leaveAtDoor,
    String? instructions,
  }) => OrderDetails(
    slot: slot ?? this.slot,
    collector: collector ?? this.collector,
    guests: guests ?? this.guests,
    indoor: indoor ?? this.indoor,
    leaveAtDoor: leaveAtDoor ?? this.leaveAtDoor,
    instructions: instructions ?? this.instructions,
  );
}
