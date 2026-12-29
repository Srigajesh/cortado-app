import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ordering/application/order_setup_controller.dart';
import '../../ordering/presentation/order_setup_sheet.dart';

import 'package:material_ui/material_ui.dart';

import '../../branches/presentation/branches_screen.dart';
import '../../menu/presentation/menu_screen.dart';
import '../../cart/application/cart_controller.dart';
import '../../cart/presentation/cart_screen.dart';
import '../application/shell_controller.dart';
import '../../home/presentation/home_screen.dart';
import '../../profile/presentation/profile_tab.dart';
import 'widgets/app_bottom_nav.dart';

/// Post-login shell: keeps each tab alive (IndexedStack) under the bottom bar.
class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(shellIndexProvider);
    return Scaffold(
      body: IndexedStack(
        index: index,
        children: const [
          HomeScreen(),
          BranchesScreen(),
          CartScreen(),
          ProfileTab(),
          MenuScreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        index: index,
        cartCount: ref.watch(cartCountProvider),
        onSelected: ref.read(shellIndexProvider.notifier).select,
        onOrder: () async {
          final notifier = ref.read(shellIndexProvider.notifier);
          if (!ref.read(orderSetupDoneProvider)) {
            if (!await showOrderSetup(context)) return;
          }
          notifier.select(ShellTab.menu);
        },
      ),
    );
  }
}
