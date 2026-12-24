import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/menu_repository.dart';
import '../domain/product.dart';

class HomeTabController extends Notifier<HomeTab> {
  @override
  HomeTab build() => HomeTab.popular;
  void select(HomeTab t) => state = t;
}

final homeTabProvider = NotifierProvider<HomeTabController, HomeTab>(
  HomeTabController.new,
);

class PickupController extends Notifier<bool> {
  @override
  bool build() => true;
  void toggle() => state = !state;
}

final pickupProvider = NotifierProvider<PickupController, bool>(
  PickupController.new,
);

/// Products for the currently selected tab.
final homeProductsProvider = Provider<List<Product>>((ref) {
  final repo = ref.watch(menuRepositoryProvider);
  return ref.watch(homeTabProvider) == HomeTab.popular
      ? repo.popular()
      : repo.quickReorder();
});

final usualOrderProvider = Provider<ReorderItem>(
  (ref) => ref.watch(menuRepositoryProvider).usual(),
);

/// Promo countdown (4m34s, ticks every second, stops at zero). Returns the
/// periodic stream directly so cancelling the subscription cancels the timer
/// immediately. The UI shows [promoCountdownStart] until the first tick.
const Duration promoCountdownStart = Duration(minutes: 4, seconds: 34);

final promoCountdownProvider = StreamProvider.autoDispose<Duration>(
  (ref) => Stream<Duration>.periodic(
    const Duration(seconds: 1),
    (i) => promoCountdownStart - Duration(seconds: i + 1),
  ).take(promoCountdownStart.inSeconds),
);
