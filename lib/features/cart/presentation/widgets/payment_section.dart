import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_radio.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../application/cart_controller.dart';
import '../../data/payment_repository.dart';
import '../../domain/cart_models.dart';

/// Wallet / Apple Pay / saved-card selection. Selecting a card reveals a CVV
/// field whose controller is owned by the parent so checkout can validate it.
class PaymentSection extends ConsumerWidget {
  const PaymentSection({super.key, required this.cvv, this.cvvError});
  final TextEditingController cvv;
  final String? cvvError;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final cards = ref.watch(savedCardsProvider);
    final balance = ref.watch(walletBalanceProvider);
    final ctrl = ref.read(cartProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.paymentType, style: AppTypography.h2Semi20),
        const SizedBox(height: AppSpacing.m),
        _MethodTile(
          icon: AppAssets.wallet,
          label: AppStrings.wallet(Formatters.bhd(balance, decimals: 0)),
          selected: cart.pay == PayMethod.wallet,
          onTap: () => ctrl.selectPayment(PayMethod.wallet),
        ),
        const SizedBox(height: AppSpacing.s),
        _MethodTile(
          icon: AppAssets.phonePay,
          label: AppStrings.applePay,
          selected: cart.pay == PayMethod.applePay,
          onTap: () => ctrl.selectPayment(PayMethod.applePay),
        ),
        const SizedBox(height: AppSpacing.l),
        Text(AppStrings.savedCards, style: AppTypography.h4),
        const SizedBox(height: AppSpacing.s),
        SizedBox(
          height: 140,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: cards.length + 1,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.m),
            itemBuilder: (_, i) {
              if (i == cards.length) {
                return _AddCard(
                  onTap: () => AppSnackbar.show(context, AppStrings.comingSoon),
                );
              }
              final c = cards[i];
              return _CardTile(
                card: c,
                selected: cart.pay == PayMethod.card && cart.cardId == c.id,
                onTap: () => ctrl.selectPayment(PayMethod.card, cardId: c.id),
              );
            },
          ),
        ),
        AnimatedSize(
          duration: AppDurations.normal,
          curve: AppCurves.standard,
          alignment: Alignment.topCenter,
          child: cart.pay == PayMethod.card
              ? Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.l),
                  child: AppTextField(
                    label: AppStrings.enterCvv,
                    hint: AppStrings.cvv,
                    controller: cvv,
                    errorText: cvvError,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String icon, label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: label,
      builder: (_, _) => AppCard(
        soft: true,
        radius: 20,
        borderColor: selected ? AppColors.orange : AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            AppSvg(icon, width: 24, height: 24),
            const SizedBox(width: AppSpacing.m),
            Expanded(child: Text(label, style: AppTypography.label)),
            AppRadio(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  const _CardTile({
    required this.card,
    required this.selected,
    required this.onTap,
  });
  final SavedCard card;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel:
          'Card ending ${card.number.substring(card.number.length - 4)}',
      builder: (_, _) => AnimatedContainer(
        duration: AppDurations.fast,
        width: 240,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE7ECEA) : AppColors.cardFill,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.green : AppColors.white,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const AppSvg(AppAssets.walletGreen, width: 24, height: 24),
                const Spacer(),
                AppRadio(selected: selected),
              ],
            ),
            const Spacer(),
            Text(
              card.number,
              style: AppTypography.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    card.holder,
                    style: AppTypography.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(card.expiry, style: AppTypography.caption),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AddCard extends StatelessWidget {
  const _AddCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      semanticLabel: AppStrings.addNewCard,
      builder: (_, _) => Container(
        width: 140,
        decoration: BoxDecoration(
          color: AppColors.cardFill,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppSvg(AppAssets.addCard, width: 28, height: 28),
            const SizedBox(height: 8),
            Text(
              AppStrings.addNewCard,
              style: AppTypography.labelSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
