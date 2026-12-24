import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bottom-nav tab indices.
abstract final class ShellTab {
  static const home = 0, branches = 1, cart = 2, profile = 3;

  /// Menu is reached from the centre Order button / category tiles, not a tab.
  static const menu = 4;
}

class ShellIndexController extends Notifier<int> {
  @override
  int build() => 0;
  void select(int i) => state = i;
}

final shellIndexProvider = NotifierProvider<ShellIndexController, int>(
  ShellIndexController.new,
);
