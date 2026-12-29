import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../home/domain/product.dart';

/// Horizontally scrolling category filters (All + every category). The active
/// chip is scrolled into view whenever the selection changes.
class MenuFilterChips extends StatefulWidget {
  const MenuFilterChips({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final ProductCategory? selected;
  final ValueChanged<ProductCategory?> onSelect;

  static const List<(ProductCategory?, String)> filters = [
    (null, AppStrings.catAll),
    (ProductCategory.cold, AppStrings.catCold),
    (ProductCategory.iceBox, AppStrings.catIceBox),
    (ProductCategory.hot, AppStrings.catHot),
    (ProductCategory.sweets, AppStrings.catBakery),
    (ProductCategory.merch, AppStrings.catMerch),
    (ProductCategory.beans, AppStrings.catBeans),
  ];

  @override
  State<MenuFilterChips> createState() => _MenuFilterChipsState();
}

class _MenuFilterChipsState extends State<MenuFilterChips> {
  final _keys = List.generate(
    MenuFilterChips.filters.length,
    (_) => GlobalKey(),
  );

  @override
  void didUpdateWidget(MenuFilterChips old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) _reveal();
  }

  @override
  void initState() {
    super.initState();
    _reveal();
  }

  void _reveal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final i = MenuFilterChips.filters.indexWhere(
        (f) => f.$1 == widget.selected,
      );
      final ctx = _keys[i].currentContext;
      if (ctx != null && mounted) {
        Scrollable.ensureVisible(
          ctx,
          alignment: 0.5,
          duration: AppDurations.normal,
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
        physics: const BouncingScrollPhysics(),
        itemCount: MenuFilterChips.filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s),
        itemBuilder: (_, i) {
          final (cat, label) = MenuFilterChips.filters[i];
          final on = cat == widget.selected;
          return PressableScale(
            key: _keys[i],
            onTap: () => widget.onSelect(cat),
            scale: 0.95,
            semanticLabel: label,
            builder: (_, _) => AnimatedContainer(
              duration: AppDurations.normal,
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? AppColors.white : AppColors.glass14,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color: on ? AppColors.white : AppColors.glassBorderStrong,
                ),
              ),
              child: AnimatedDefaultTextStyle(
                duration: AppDurations.normal,
                style: AppTypography.label.copyWith(
                  color: on ? AppColors.green : AppColors.white,
                  fontWeight: on ? FontWeight.w700 : FontWeight.w600,
                ),
                child: Text(label),
              ),
            ),
          );
        },
      ),
    );
  }
}
