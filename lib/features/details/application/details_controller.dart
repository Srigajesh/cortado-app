import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/details_models.dart';

String _newId() => DateTime.now().microsecondsSinceEpoch.toString();

class AddressBook extends Notifier<Book<Address>> {
  @override
  Book<Address> build() => const Book([
    Address(
      id: 'a1',
      label: 'Home',
      area: 'Seef, Manama',
      block: '428',
      road: '2815',
      building: '12',
      flat: '4',
    ),
  ], 'a1');

  void add(Address a) => state = Book([...state.items, a], a.id);

  void select(String id) => state = Book(state.items, id);

  void remove(String id) {
    final items = [...state.items]..removeWhere((a) => a.id == id);
    final sel = state.selectedId == id
        ? (items.isEmpty ? null : items.first.id)
        : state.selectedId;
    state = Book(items, sel);
  }

  static String nextId() => _newId();
}

final addressBookProvider = NotifierProvider<AddressBook, Book<Address>>(
  AddressBook.new,
);

class Garage extends Notifier<Book<Car>> {
  @override
  Book<Car> build() => const Book([]);

  void add(Car c) => state = Book([...state.items, c], c.id);
  void select(String id) => state = Book(state.items, id);

  void remove(String id) {
    final items = [...state.items]..removeWhere((c) => c.id == id);
    final sel = state.selectedId == id
        ? (items.isEmpty ? null : items.first.id)
        : state.selectedId;
    state = Book(items, sel);
  }

  static String nextId() => _newId();
}

final garageProvider = NotifierProvider<Garage, Book<Car>>(Garage.new);

class GiftCards extends Notifier<List<GiftCard>> {
  /// Codes that can be redeemed in the demo.
  static const redeemable = {'GIFT25': 25.0, 'GIFT50': 50.0};

  @override
  List<GiftCard> build() => const [];

  /// Redeems a code; returns the amount, or null if invalid / already added.
  double? redeem(String code) {
    final c = code.trim().toUpperCase();
    final amount = redeemable[c];
    if (amount == null || state.any((g) => g.code == c)) return null;
    state = [...state, GiftCard(id: _newId(), code: c, balance: amount)];
    return amount;
  }

  /// Buys a gift card for [to]; returns it.
  GiftCard buy(double amount, String to) {
    final g = GiftCard(
      id: _newId(),
      code: 'CRT${_newId().substring(_newId().length - 6)}',
      balance: amount,
      from: to,
    );
    state = [...state, g];
    return g;
  }

  double get total => state.fold(0, (a, g) => a + g.balance);
}

final giftCardsProvider = NotifierProvider<GiftCards, List<GiftCard>>(
  GiftCards.new,
);

class OrderDetailsController extends Notifier<OrderDetails> {
  @override
  OrderDetails build() => const OrderDetails();

  void update(OrderDetails Function(OrderDetails d) f) => state = f(state);
}

final orderDetailsProvider =
    NotifierProvider<OrderDetailsController, OrderDetails>(
      OrderDetailsController.new,
    );

/// Pickup / delivery time choices.
const timeSlots = [OrderDetails.asap, '15 min', '30 min', '45 min', '1 hour'];
