import 'package:material_ui/material_ui.dart';

import '../../../ordering/presentation/order_context_bar.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_shadows.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_back_button.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../home/domain/product.dart';
import 'menu_filter_chips.dart';

/// Green band: back + title, search with filter, category tiles.
class MenuHeader extends StatelessWidget {
  const MenuHeader({
    super.key,
    required this.controller,
    required this.selected,
    required this.onBack,
    required this.onQuery,
    required this.onVoice,
    required this.onFilter,
    required this.onCategory,
  });

  final TextEditingController controller;
  final ProductCategory? selected;
  final VoidCallback onBack, onVoice, onFilter;
  final ValueChanged<String> onQuery;
  final ValueChanged<ProductCategory?> onCategory;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.l),
          child: Column(
            children: [
              SizedBox(
                height: 64,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
                  child: Row(
                    children: [
                      AppBackButton(onDark: true, onPressed: onBack),
                      const SizedBox(width: AppSpacing.l),
                      Text(
                        AppStrings.menuTitle.toUpperCase(),
                        style: AppTypography.display16.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.m),
                      const Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: OrderContextBar(onDark: true),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          boxShadow: AppShadows.cardSm,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller,
                                onChanged: onQuery,
                                textInputAction: TextInputAction.search,
                                style: AppTypography.input,
                                decoration: InputDecoration(
                                  isCollapsed: true,
                                  border: InputBorder.none,
                                  hintText: AppStrings.searchMenu,
                                  hintStyle: AppTypography.input.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.m),
                            const AppSvg(
                              AppAssets.search,
                              width: 20,
                              height: 20,
                            ),
                            const SizedBox(width: AppSpacing.m),
                            Container(
                              width: 1,
                              height: 20,
                              color: AppColors.border,
                            ),
                            const SizedBox(width: AppSpacing.m),
                            PressableScale(
                              onTap: onVoice,
                              scale: 0.85,
                              semanticLabel: 'Voice search',
                              builder: (_, _) => const AppSvg(
                                AppAssets.mic,
                                width: 20,
                                height: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.m),
                    PressableScale(
                      onTap: onFilter,
                      scale: 0.92,
                      semanticLabel: 'Filter',
                      builder: (_, _) => const AppSvg(
                        AppAssets.filterButton,
                        width: 48,
                        height: 48,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.l),
              MenuFilterChips(selected: selected, onSelect: onCategory),
            ],
          ),
        ),
      ),
    );
  }
}
