import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/api_config.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_svg.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/social_button.dart';
import '../../../core/widgets/text_divider.dart';
import '../../../core/router/app_routes.dart';
import '../application/auth_flow.dart';
import '../application/sign_in_controller.dart';
import '../domain/auth_models.dart';

class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctrl = ref.read(signInControllerProvider.notifier);

    ref.listen(signInControllerProvider.select((s) => s.message), (_, msg) {
      if (msg == null) return;
      AppSnackbar.show(context, msg);
      ctrl.clearMessage();
    });

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => FocusScope.of(context).unfocus(),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.maxContentWidth,
                ),
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.l,
                    AppSpacing.huge,
                    AppSpacing.l,
                    AppSpacing.xl,
                  ),
                  child: const _SignInBody(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignInBody extends ConsumerStatefulWidget {
  const _SignInBody();

  @override
  ConsumerState<_SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends ConsumerState<_SignInBody> {
  final _phone = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submitPhone() async {
    FocusScope.of(context).unfocus();
    final phone = await ref
        .read(signInControllerProvider.notifier)
        .submitPhone();
    if (phone != null && mounted) {
      context.push(AppRoutes.verifyOtp, extra: phone);
    }
  }

  Future<void> _social(SocialProvider provider) async {
    final result = await ref
        .read(signInControllerProvider.notifier)
        .social(provider);
    if (result != null && mounted) routeAfterAuth(context, ref, result);
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = ref.read(signInControllerProvider.notifier);
    final s = ref.watch(signInControllerProvider);
    const step = AppDurations.stagger;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeSlideIn(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.signInTitle, style: AppTypography.h1),
              const SizedBox(height: AppSpacing.s),
              Text(AppStrings.signInSubtitle, style: AppTypography.bodyLarge),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        FadeSlideIn(
          delay: step,
          child: Column(
            children: [
              AppTextField(
                label: AppStrings.phoneLabel,
                controller: _phone,
                hint: AppStrings.phoneHint,
                prefixText: ApiConfig.defaultDialCode,
                errorText: s.phoneError,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(ApiConfig.phoneMaxDigits),
                ],
                onChanged: ctrl.phoneChanged,
                onSubmitted: (_) => _submitPhone(),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: AppStrings.continueLabel,
                isLoading: s.loading == SignInMethod.phone,
                onPressed: s.isBusy ? null : _submitPhone,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        FadeSlideIn(
          delay: step * 2,
          child: const TextDivider(text: AppStrings.or),
        ),
        const SizedBox(height: AppSpacing.xl),
        FadeSlideIn(
          delay: step * 3,
          child: Column(
            children: [
              SocialButton(
                label: AppStrings.continueWithGoogle,
                icon: const AppSvg(AppAssets.google),
                onPressed: s.isBusy
                    ? null
                    : () => _social(SocialProvider.google),
              ),
              const SizedBox(height: AppSpacing.m),
              SocialButton(
                dark: true,
                label: AppStrings.continueWithApple,
                icon: const AppSvg(AppAssets.apple),
                onPressed: s.isBusy
                    ? null
                    : () => _social(SocialProvider.apple),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        FadeSlideIn(
          delay: step * 4,
          child: SizedBox(
            width: double.infinity,
            child: Text(
              AppStrings.terms,
              textAlign: TextAlign.center,
              style: AppTypography.caption,
            ),
          ),
        ),
      ],
    );
  }
}
