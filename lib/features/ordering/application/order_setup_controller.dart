import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the customer has confirmed an order type + café this session.
/// The centre "Order" button shows the setup sheet until this is true.
class OrderSetupDone extends Notifier<bool> {
  @override
  bool build() => false;
  void markDone() => state = true;
}

final orderSetupDoneProvider = NotifierProvider<OrderSetupDone, bool>(
  OrderSetupDone.new,
);
