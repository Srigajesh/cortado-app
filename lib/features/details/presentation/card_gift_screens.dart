import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_shadows.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../auth/application/session_controller.dart';
import '../../cart/application/cart_controller.dart';
import '../../cart/data/payment_repository.dart';
import '../../cart/domain/cart_models.dart';
import '../application/details_controller.dart';
import 'widgets/details_widgets.dart';

/// Groups digits as "1234 5678 9012 3456".
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue old, TextEditingValue v) {
    final d = v.text.replaceAll(RegExp(r'\D'), '');
    final t = d.length > 16 ? d.substring(0, 16) : d;
    final out = [
      for (var i = 0; i < t.length; i += 4)
        t.substring(i, i + 4 > t.length ? t.length : i + 4),
    ].join(' ');
    return TextEditingValue(
      text: out,
      selection: TextSelection.collapsed(offset: out.length),
    );
  }
}

/// "MMYY" → "MM/YY".
class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue old, TextEditingValue v) {
    final d = v.text.replaceAll(RegExp(r'\D'), '');
    final t = d.length > 4 ? d.substring(0, 4) : d;
    final out = t.length > 2 ? '${t.substring(0, 2)}/${t.substring(2)}' : t;
    return TextEditingValue(
      text: out,
      selection: TextSelection.collapsed(offset: out.length),
    );
  }
}

class AddCardScreen extends ConsumerStatefulWidget {
  const AddCardScreen({super.key});

  @override
  ConsumerState<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends ConsumerState<AddCardScreen> {
  final _number = TextEditingController();
  final _holder = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    for (final c in [_number, _holder, _expiry, _cvv]) {
      c.dispose();
    }
    super.dispose();
  }

  String? get _numberErr => _submitted && _number.text.length != 19
      ? AppStrings.cardNumberInvalid
      : null;
  String? get _holderErr => _submitted && _holder.text.trim().isEmpty
      ? AppStrings.fieldRequired
      : null;
  String? get _cvvErr =>
      _submitted && _cvv.text.length != 3 ? AppStrings.cvvInvalid : null;
  String? get _expiryErr {
    if (!_submitted) return null;
    final m = RegExp(r'^(\d\d)/(\d\d)$').firstMatch(_expiry.text);
    if (m == null) return AppStrings.expiryInvalid;
    final month = int.parse(m[1]!);
    final year = 2000 + int.parse(m[2]!);
    final now = DateTime.now();
    if (month < 1 || month > 12) return AppStrings.expiryInvalid;
    if (year < now.year || (year == now.year && month < now.month)) {
      return AppStrings.expiryInvalid;
    }
    return null;
  }

  void _save() {
    setState(() => _submitted = true);
    if ([_numberErr, _holderErr, _expiryErr, _cvvErr].any((e) => e != null)) {
      return;
    }
    final card = SavedCard(
      id: 'c${DateTime.now().microsecondsSinceEpoch}',
      number: _number.text,
      holder: _holder.text.trim(),
      expiry: _expiry.text,
    );
    ref.read(savedCardsProvider.notifier).add(card);
    ref
        .read(cartProvider.notifier)
        .selectPayment(PayMethod.card, cardId: card.id);
    AppSnackbar.show(context, AppStrings.cardSaved);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);
    final digits = _number.text.replaceAll(' ', '');
    final shown = digits.padRight(16, '•');
    final preview = [for (var i = 0; i < 16; i += 4) shown.substring(i, i + 4)]
        .join(' ');
    return DetailsPage(
      title: AppStrings.addNewCard,
      actionLabel: AppStrings.saveCard,
      onAction: _save,
      children: [
        Container(
          height: 170,
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            gradient: AppColors.greenPillGradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.contactless_outlined, color: AppColors.white),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  preview,
                  style: AppTypography.h3Bold.copyWith(color: AppColors.white),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _holder.text.trim().isEmpty
                          ? AppStrings.cardHolder.toUpperCase()
                          : _holder.text.trim().toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  Text(
                    _expiry.text.isEmpty ? 'MM/YY' : _expiry.text,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        AppTextField(
          label: AppStrings.cardNumber,
          hint: '0000 0000 0000 0000',
          controller: _number,
          keyboardType: TextInputType.number,
          inputFormatters: [_CardNumberFormatter()],
          errorText: _numberErr,
          onChanged: (_) => setState(() {}),
          textInputAction: TextInputAction.next,
        ),
        gap,
        AppTextField(
          label: AppStrings.cardHolder,
          hint: 'Name on card',
          controller: _holder,
          errorText: _holderErr,
          onChanged: (_) => setState(() {}),
          textInputAction: TextInputAction.next,
        ),
        gap,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: AppStrings.expiry,
                hint: 'MM/YY',
                controller: _expiry,
                keyboardType: TextInputType.number,
                inputFormatters: [_ExpiryFormatter()],
                errorText: _expiryErr,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: 'CVV',
                hint: '•••',
                controller: _cvv,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                errorText: _cvvErr,
                textInputAction: TextInputAction.done,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class GiftCardsScreen extends ConsumerStatefulWidget {
  const GiftCardsScreen({super.key});

  @override
  ConsumerState<GiftCardsScreen> createState() => _GiftCardsScreenState();
}

class _GiftCardsScreenState extends ConsumerState<GiftCardsScreen> {
  final _code = TextEditingController();
  final _to = TextEditingController();
  String _amount = '25';
  String? _codeError;

  @override
  void dispose() {
    _code.dispose();
    _to.dispose();
    super.dispose();
  }

  void _redeem() {
    final amount = ref.read(giftCardsProvider.notifier).redeem(_code.text);
    setState(
      () => _codeError = amount == null ? AppStrings.giftCodeInvalid : null,
    );
    if (amount != null) {
      _code.clear();
      AppSnackbar.show(
        context,
        AppStrings.giftRedeemed(Formatters.bhdTrim(amount)),
      );
    }
  }

  void _buy() {
    final to = _to.text.trim().isEmpty
        ? (ref.read(sessionProvider)?.fullName ?? 'Me')
        : _to.text.trim();
    final g = ref
        .read(giftCardsProvider.notifier)
        .buy(double.parse(_amount), to);
    _to.clear();
    AppSnackbar.show(context, AppStrings.giftBought(g.code));
  }

  @override
  Widget build(BuildContext context) {
    final cards = ref.watch(giftCardsProvider);
    final balance = cards.fold<double>(0, (a, g) => a + g.balance);
    return DetailsPage(
      title: AppStrings.giftCards,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            gradient: AppColors.greenPillGradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: AppShadows.card,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.giftBalance,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.addressOnGreen,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      Formatters.bhdTrim(balance),
                      style: AppTypography.h1.copyWith(color: AppColors.white),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.card_giftcard_rounded,
                color: AppColors.white,
                size: 40,
              ),
            ],
          ),
        ),
        DetailsSection(
          AppStrings.redeemCode,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppTextField(
                  label: AppStrings.giftCode,
                  hint: 'GIFT25',
                  controller: _code,
                  errorText: _codeError,
                  onSubmitted: (_) => _redeem(),
                ),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: 26),
                child: SizedBox(
                  width: 110,
                  child: AppButton(
                    label: AppStrings.redeem,
                    compact: true,
                    onPressed: _redeem,
                  ),
                ),
              ),
            ],
          ),
        ),
        DetailsSection(
          AppStrings.buyGiftCard,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChoiceChips(
                options: const ['10', '25', '50', '100'],
                selected: _amount,
                onSelect: (v) => setState(() => _amount = v),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: AppStrings.giftRecipient,
                hint: AppStrings.giftRecipientHint,
                controller: _to,
              ),
              const SizedBox(height: 16),
              AppButton(label: 'Buy · BHD $_amount', onPressed: _buy),
            ],
          ),
        ),
        if (cards.isNotEmpty)
          DetailsSection(
            AppStrings.myGiftCards,
            Column(
              children: [
                for (final g in cards)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SavedTile(
                      icon: Icons.card_giftcard_rounded,
                      title: g.code,
                      subtitle: g.from.isEmpty ? 'Redeemed' : 'For ${g.from}',
                      selected: false,
                      onTap: () {},
                      trailingText: Formatters.bhdTrim(g.balance),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
