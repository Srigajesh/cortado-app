import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/cart_models.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key, required this.cart});
  final CartState cart;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.orderDetails, style: AppTypography.h2Semi20),
        const SizedBox(height: AppSpacing.m),
        AppCard(
          soft: true,
          child: Column(
            children: [
              _Row(AppStrings.subTotal, Formatters.bhdTrim(cart.subtotal)),
              if (cart.discount > 0) ...[
                const SizedBox(height: 10),
                _Row(
                  AppStrings.discount,
                  '- ${Formatters.bhdTrim(cart.discount)}',
                  valueColor: AppColors.orange,
                ),
              ],
              const SizedBox(height: 10),
              _Row(AppStrings.tax, Formatters.bhdTrim(cart.tax)),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(height: 1, color: AppColors.divider),
              ),
              _Row(AppStrings.total, Formatters.bhdTrim(cart.total), big: true),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.m),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.divider,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Image.asset(AppAssets.coin, width: 24, height: 24),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Text(
                  AppStrings.earningPoints(cart.points),
                  style: AppTypography.label,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.big = false, this.valueColor});
  final String label, value;
  final bool big;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final style = big ? AppTypography.priceLarge : AppTypography.bodyLarge;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Flexible(
          child: Text(
            value,
            style: style.copyWith(color: valueColor),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
