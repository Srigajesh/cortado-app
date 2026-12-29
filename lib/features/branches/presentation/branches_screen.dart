import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../cart/application/cart_controller.dart';
import '../../cart/domain/cart_models.dart';

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_header_scaffold.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../shell/application/shell_controller.dart';
import '../application/branches_controller.dart';
import '../data/cafe_repository.dart';
import 'widgets/cafe_card.dart';

class BranchesScreen extends ConsumerWidget {
  const BranchesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cafes = ref.watch(cafesProvider);
    final selected = ref.watch(selectedCafeProvider);
    final favs = ref.watch(favouritesProvider);
    return AppHeaderScaffold(
      title: AppStrings.selectCafe,
      onBack: () => ref.read(shellIndexProvider.notifier).select(0),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.l,
          AppSpacing.xl,
          AppSpacing.l,
          AppSpacing.xl,
        ),
        children: [
          Text(AppStrings.cafesTitle, style: AppTypography.h2Semi20),
          const SizedBox(height: 4),
          Text(
            AppStrings.cafesSubtitle,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          for (final (i, c) in cafes.indexed) ...[
            FadeSlideIn(
              delay: Duration(milliseconds: 60 * i),
              child: CafeCard(
                cafe: c,
                selected: c.id == selected.id,
                favourite: favs.contains(c.id),
                onTap: () {
                  ref.read(selectedCafeProvider.notifier).select(c);
                  final type = ref.read(cartProvider).orderType;
                  if (!c.supports(type.service)) {
                    final alt = OrderType.values.firstWhere(
                      (t) => c.supports(t.service),
                      orElse: () => type,
                    );
                    ref.read(cartProvider.notifier).setOrderType(alt);
                    AppSnackbar.show(
                      context,
                      AppStrings.switchedType(alt.label, c.branchLabel),
                    );
                    return;
                  }
                  AppSnackbar.show(context, AppStrings.cafeSelected(c.name));
                },
                onFavourite: () {
                  final added = ref
                      .read(favouritesProvider.notifier)
                      .toggle(c.id);
                  AppSnackbar.show(
                    context,
                    added
                        ? AppStrings.favouriteAdded
                        : AppStrings.favouriteRemoved,
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.l),
          ],
        ],
      ),
    );
  }
}
