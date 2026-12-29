import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_svg.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../cart/application/cart_controller.dart';
import '../../home/domain/product.dart';
import '../../home/presentation/widgets/product_card.dart';
import '../../shell/application/shell_controller.dart';
import '../application/menu_controller.dart';
import 'widgets/menu_header.dart';

/// Menu: search + category tiles, then a 2-up product grid.
class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _back() {
    FocusScope.of(context).unfocus();
    _search.clear();
    ref.read(menuQueryProvider.notifier).set('');
    ref.read(menuCategoryProvider.notifier).clear();
    ref.read(shellIndexProvider.notifier).select(ShellTab.home);
  }

  Future<void> _pickSort() async {
    final s = await AppBottomSheet.pickOne<MenuSort>(
      context,
      title: AppStrings.sortBy,
      selected: ref.read(menuSortProvider),
      options: const [
        (MenuSort.popular, AppStrings.sortPopular),
        (MenuSort.priceLow, AppStrings.sortPriceLow),
        (MenuSort.priceHigh, AppStrings.sortPriceHigh),
        (MenuSort.name, AppStrings.sortName),
      ],
    );
    if (s != null) ref.read(menuSortProvider.notifier).set(s);
  }

  static String _sortName(MenuSort s) => switch (s) {
    MenuSort.popular => AppStrings.sortPopular,
    MenuSort.priceLow => 'Price ↑',
    MenuSort.priceHigh => 'Price ↓',
    MenuSort.name => 'Name',
  };

  static String _title(ProductCategory c) => switch (c) {
    ProductCategory.cold => AppStrings.catCold,
    ProductCategory.iceBox => AppStrings.catIceBox,
    ProductCategory.hot => AppStrings.catHot,
    ProductCategory.sweets => AppStrings.catBakery,
    ProductCategory.merch => AppStrings.brewingProducts,
    ProductCategory.beans => AppStrings.catBeans,
  };

  void _add(Product p) {
    ref.read(cartProvider.notifier).addProduct(p);
    AppSnackbar.show(context, AppStrings.added(p.name));
  }

  /// One titled section per category when browsing All; a single section
  /// otherwise (search results are always one flat list).
  List<(String, List<Product>)> _sections(List<Product> items, bool searching) {
    if (searching) return [(AppStrings.searchResults, items)];
    return [
      for (final c in ProductCategory.values)
        if (items.any((p) => p.category == c))
          (
            _title(c),
            [
              for (final p in items)
                if (p.category == c) p,
            ],
          ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final category = ref.watch(menuCategoryProvider);
    final query = ref.watch(menuQueryProvider);
    final sort = ref.watch(menuSortProvider);
    final items = ref.watch(menuItemsProvider);
    final searching = query.trim().isNotEmpty;

    void soon() => AppSnackbar.show(context, AppStrings.comingSoon);

    return ColoredBox(
      color: AppColors.ivory,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: MenuHeader(
                controller: _search,
                selected: category,
                onBack: _back,
                onQuery: ref.read(menuQueryProvider.notifier).set,
                onVoice: soon,
                onFilter: soon,
                onCategory: ref.read(menuCategoryProvider.notifier).select,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.l,
                20,
                AppSpacing.l,
                AppSpacing.xl,
              ),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSizes.maxContentWidth,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Toolbar(
                          count: items.length,
                          sortLabel: _sortName(sort),
                          onSort: _pickSort,
                        ),
                        const SizedBox(height: AppSpacing.l),
                        AnimatedSwitcher(
                          duration: AppDurations.normal,
                          child: items.isEmpty
                              ? const _NoResults(key: ValueKey('none'))
                              : Column(
                                  key: ValueKey('$category$query$sort'),
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    for (final (i, sec) in _sections(
                                      items,
                                      searching,
                                    ).indexed) ...[
                                      if (i > 0)
                                        const SizedBox(height: AppSpacing.xl),
                                      Text(
                                        sec.$1.toUpperCase(),
                                        style: AppTypography.display18.copyWith(
                                          color: AppColors.green,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      const SizedBox(height: AppSpacing.m),
                                      _Grid(items: sec.$2, onAdd: _add),
                                    ],
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.count,
    required this.sortLabel,
    required this.onSort,
  });
  final int count;
  final String sortLabel;
  final VoidCallback onSort;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppStrings.itemCount(count),
          style: AppTypography.bodyDefault.copyWith(fontSize: 13),
        ),
        const SizedBox(width: AppSpacing.m),
        Flexible(
          child: PressableScale(
            onTap: onSort,
            scale: 0.96,
            semanticLabel: AppStrings.sortBy,
            builder: (_, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    AppStrings.sortLabel(sortLabel),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.label.copyWith(fontSize: 13),
                  ),
                ),
                const SizedBox(width: 6),
                const RotatedBox(
                  quarterTurns: 2,
                  child: AppSvg(AppAssets.sortArrow, width: 9, height: 7),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Two-up grid; each row is as tall as its taller card.
class _Grid extends StatelessWidget {
  const _Grid({required this.items, required this.onAdd});
  final List<Product> items;
  final ValueChanged<Product> onAdd;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      final a = items[i];
      final b = i + 1 < items.length ? items[i + 1] : null;
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ProductCard(
                  fluid: true,
                  product: a,
                  onAdd: () => onAdd(a),
                  onTap: () => context.push(AppRoutes.product(a.id)),
                ),
              ),
              const SizedBox(width: AppSpacing.l),
              Expanded(
                child: b == null
                    ? const SizedBox.shrink()
                    : ProductCard(
                        fluid: true,
                        product: b,
                        onAdd: () => onAdd(b),
                        onTap: () => context.push(AppRoutes.product(b.id)),
                      ),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < items.length) rows.add(const SizedBox(height: AppSpacing.l));
    }
    return Column(children: rows);
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Text(AppStrings.noResults, style: AppTypography.bodyLarge),
      ),
    );
  }
}
