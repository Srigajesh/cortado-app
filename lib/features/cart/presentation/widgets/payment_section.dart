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
import '../../../../core/constants/app_shadows.dart';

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
        AppCard(
          soft: true,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              _MethodRow(
                icon: AppAssets.wallet,
                label: AppStrings.wallet(Formatters.bhd(balance, decimals: 0)),
                caption: AppStrings.walletCaption,
                selected: cart.pay == PayMethod.wallet,
                onTap: () => ctrl.selectPayment(PayMethod.wallet),
              ),
              const Divider(height: 1, color: AppColors.divider),
              _MethodRow(
                icon: AppAssets.phonePay,
                label: AppStrings.applePay,
                caption: AppStrings.applePayCaption,
                selected: cart.pay == PayMethod.applePay,
                onTap: () => ctrl.selectPayment(PayMethod.applePay),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(AppStrings.savedCards, style: AppTypography.h4),
        const SizedBox(height: AppSpacing.m),
        SizedBox(
          height: 172,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: const EdgeInsets.only(bottom: 16),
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

class _MethodRow extends StatelessWidget {
  const _MethodRow({
    required this.icon,
    required this.label,
    required this.caption,
    required this.selected,
    required this.onTap,
  });
  final String icon, label, caption;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: label,
      builder: (_, _) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.divider,
                shape: BoxShape.circle,
              ),
              child: AppSvg(icon, width: 22, height: 22),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTypography.label),
                  Text(
                    caption,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            AppRadio(selected: selected),
          ],
        ),
      ),
    );
  }
}

/// Credit-card visual: dark green gradient, chip, masked number.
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
    final last4 = card.number.substring(card.number.length - 4);
    const light = TextStyle(color: AppColors.white);
    return PressableScale(
      onTap: onTap,
      scale: 0.97,
      semanticLabel: 'Card ending $last4',
      builder: (_, _) => AnimatedContainer(
        duration: AppDurations.normal,
        curve: AppCurves.standard,
        width: 256,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.greenPillGradient,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppColors.orange : Colors.transparent,
            width: 2,
          ),
          boxShadow: AppShadows.tinted(
            AppColors.green,
            strength: selected ? 1.2 : 0.7,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9C98B),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const Spacer(),
                AnimatedScale(
                  scale: selected ? 1 : 0,
                  duration: AppDurations.fast,
                  curve: AppCurves.bounce,
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.orangeLight,
                    size: 24,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              '••••  ••••  ••••  $last4',
              maxLines: 1,
              style: AppTypography.h4.merge(light).copyWith(letterSpacing: 1),
            ),
            const SizedBox(height: AppSpacing.s),
            Row(
              children: [
                Expanded(
                  child: Text(
                    card.holder.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.merge(light),
                  ),
                ),
                const SizedBox(width: AppSpacing.s),
                Text(card.expiry, style: AppTypography.caption.merge(light)),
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
        width: 132,
        decoration: BoxDecoration(
          color: AppColors.cardFill,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.orange.withValues(alpha: 0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.orangeTint,
                shape: BoxShape.circle,
              ),
              child: const AppSvg(AppAssets.addCard, width: 22, height: 22),
            ),
            const SizedBox(height: AppSpacing.s),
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
