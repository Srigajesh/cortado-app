import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../branches/presentation/branches_screen.dart';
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
