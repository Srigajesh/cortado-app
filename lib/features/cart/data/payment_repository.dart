import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/cart_models.dart';

/// Wallet balance and saved cards (stubbed).
final walletBalanceProvider = Provider<double>((_) => 100);

class SavedCards extends Notifier<List<SavedCard>> {
  @override
  List<SavedCard> build() => const [
    SavedCard(
      id: 'c1',
      number: '6037 9975 9598 3090',
      holder: 'Zayn Ahmed',
      expiry: '02/32',
    ),
    SavedCard(
      id: 'c2',
      number: '5412 7534 0098 1122',
      holder: 'Zayn Ahmed',
      expiry: '08/29',
    ),
  ];

  void add(SavedCard c) => state = [...state, c];
}

final savedCardsProvider = NotifierProvider<SavedCards, List<SavedCard>>(
  SavedCards.new,
);
