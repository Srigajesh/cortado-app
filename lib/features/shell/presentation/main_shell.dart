import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../cart/application/cart_controller.dart';
import '../../home/presentation/home_screen.dart';
import '../../profile/presentation/profile_tab.dart';
import 'widgets/app_bottom_nav.dart';
import 'widgets/coming_soon_tab.dart';

class ShellIndexController extends Notifier<int> {
  @override
  int build() => 0;
  void select(int i) => state = i;
}

final shellIndexProvider = NotifierProvider<ShellIndexController, int>(
  ShellIndexController.new,
);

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
          ComingSoonTab(title: AppStrings.navBranches),
          ComingSoonTab(title: AppStrings.navCart),
          ProfileTab(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        index: index,
        cartCount: ref.watch(cartCountProvider),
        onSelected: ref.read(shellIndexProvider.notifier).select,
        onOrder: () => AppSnackbar.show(context, AppStrings.comingSoon),
      ),
    );
  }
}
