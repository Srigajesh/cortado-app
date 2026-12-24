import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/cafe_repository.dart';
import '../domain/cafe.dart';

/// The café orders are placed at (also shown in the Home header).
class SelectedCafeController extends Notifier<Cafe> {
  @override
  Cafe build() => ref.read(cafesProvider).firstWhere((c) => c.id == 'seef');
  void select(Cafe c) => state = c;
}

final selectedCafeProvider = NotifierProvider<SelectedCafeController, Cafe>(
  SelectedCafeController.new,
);

class FavouritesController extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  /// Toggles and returns true when the café is now a favourite.
  bool toggle(String id) {
    final next = {...state};
    final added = next.add(id);
    if (!added) next.remove(id);
    state = next;
    return added;
  }
}

final favouritesProvider = NotifierProvider<FavouritesController, Set<String>>(
  FavouritesController.new,
);
