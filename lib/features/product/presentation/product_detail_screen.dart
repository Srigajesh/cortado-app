import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/quantity_stepper.dart';
import '../../../core/widgets/sticky_action_bar.dart';
import '../../cart/application/cart_controller.dart';
import '../../cart/domain/cart_models.dart';
import '../../home/data/menu_repository.dart';
import '../../home/domain/product.dart';
import '../../ordering/presentation/order_context_bar.dart';
import '../application/product_detail_controller.dart';
import '../domain/product_options.dart';
import 'widgets/option_group_view.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.productId});
  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matches = ref
        .read(menuRepositoryProvider)
        .all()
        .where((p) => p.id == productId);
    if (matches.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.ivory,
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.l),
                  child: const AppBackButton(),
                ),
              ),
              const Expanded(
                child: EmptyState(
                  illustration: Icon(
                    Icons.coffee_outlined,
                    size: 64,
                    color: AppColors.orange,
                  ),
                  title: AppStrings.itemNotFound,
                  subtitle: '',
                ),
              ),
            ],
          ),
        ),
      );
    }
    return _Detail(product: matches.first);
  }
}

class _Detail extends ConsumerWidget {
  const _Detail({required this.product});
  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(productDetailProvider(product));
    final ctl = ref.read(productDetailProvider(product).notifier);
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _Hero(product: product)),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.xl,
                    AppSpacing.xl,
                    AppSpacing.xl,
                  ),
                  sliver: SliverList.list(
                    children: [
                      Text(product.name, style: AppTypography.h2Semi20),
                      if (product.subtitle.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          product.subtitle,
                          style: AppTypography.bodyLarge.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.m),
                      Text(
                        descriptionFor(product),
                        style: AppTypography.bodyDefault.copyWith(
                          color: AppColors.textBody,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.l),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: OrderContextBar(),
                      ),
                      for (final g in s.groups) ...[
                        const SizedBox(height: AppSpacing.xl),
                        OptionGroupView(
                          group: g,
                          picked: s.picked[g.id] ?? const {},
                          onToggle: (o) => ctl.toggle(g, o),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          StickyActionBar(
            child: Row(
              children: [
                QuantityStepper(value: s.qty, max: 20, onChanged: ctl.setQty),
                const SizedBox(width: AppSpacing.l),
                Expanded(
                  child: AppButton(
                    label:
                        '${AppStrings.addToCart} · BHD ${Formatters.number(s.total)}',
                    onPressed: () {
                      ref
                          .read(cartProvider.notifier)
                          .addLine(
                            CartLine(
                              id: s.lineId,
                              name: product.name,
                              unitPrice: s.unitPrice,
                              image: product.image,
                              qty: s.qty,
                              options: s.summary,
                            ),
                          );
                      Navigator.of(context).maybePop();
                      AppSnackbar.show(context, AppStrings.added(product.name));
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: const BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(32),
              ),
              child: Image.asset(
                product.image,
                fit: BoxFit.cover,
                cacheWidth: 900,
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + AppSpacing.m,
            left: AppSpacing.l,
            child: const AppBackButton(),
          ),
        ],
      ),
    );
  }
}
