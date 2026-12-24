import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/api_config.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../application/auth_flow.dart';
import '../application/otp_controller.dart';
import 'widgets/otp_input.dart';

class OtpScreen extends ConsumerWidget {
  const OtpScreen({super.key, required this.phone});

  /// E.164 phone number the code was sent to.
  final String phone;

  String get _display {
    final dial = ApiConfig.defaultDialCode;
    return phone.startsWith(dial)
        ? Formatters.phone(dial, phone.substring(dial.length))
        : phone;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = otpControllerProvider(phone);
    final ctrl = ref.read(provider.notifier);
    final s = ref.watch(provider);

    Future<void> verify() async {
      FocusScope.of(context).unfocus();
      final result = await ctrl.verify();
      if (result != null && context.mounted) {
        routeAfterAuth(context, ref, result);
      }
    }

    Future<void> resend() async {
      if (await ctrl.resend() && context.mounted) {
        AppSnackbar.show(context, AppStrings.codeResent);
      }
    }

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.maxContentWidth,
              ),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 64,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: AppBackButton(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    FadeSlideIn(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(AppStrings.otpTitle, style: AppTypography.h2),
                          const SizedBox(height: AppSpacing.s),
                          Text(
                            AppStrings.otpSubtitle(_display),
                            style: AppTypography.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    FadeSlideIn(
                      delay: AppDurations.stagger,
                      child: OtpInput(
                        value: s.code,
                        hasError: s.error != null,
                        enabled: !s.verifying,
                        onChanged: ctrl.codeChanged,
                        onCompleted: verify,
                      ),
                    ),
                    AnimatedSize(
                      duration: AppDurations.fast,
                      alignment: Alignment.topLeft,
                      child: s.error == null
                          ? const SizedBox(width: double.infinity)
                          : Padding(
                              padding: const EdgeInsets.only(top: AppSpacing.m),
                              child: Text(
                                s.error!,
                                style: AppTypography.bodyDefault.copyWith(
                                  color: AppColors.error,
                                ),
                              ),
                            ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    _ResendRow(
                      secondsLeft: s.secondsLeft,
                      canResend: s.canResend,
                      onResend: resend,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AppButton(
                      label: AppStrings.verify,
                      isLoading: s.verifying,
                      onPressed: s.isComplete ? verify : null,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Center(
                      child: PressableScale(
                        onTap: () => context.pop(),
                        scale: 0.96,
                        builder: (_, _) => Padding(
                          padding: const EdgeInsets.all(AppSpacing.s),
                          child: Text(
                            AppStrings.changePhone,
                            style: AppTypography.label,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResendRow extends StatelessWidget {
  const _ResendRow({
    required this.secondsLeft,
    required this.canResend,
    required this.onResend,
  });
  final int secondsLeft;
  final bool canResend;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.xs,
      children: [
        Text(AppStrings.didntGetCode, style: AppTypography.bodyDefault),
        AnimatedSwitcher(
          duration: AppDurations.fast,
          child: canResend
              ? PressableScale(
                  key: const ValueKey('resend'),
                  onTap: onResend,
                  builder: (_, _) => Text(
                    AppStrings.resend,
                    style: AppTypography.link.copyWith(
                      fontSize: 14,
                      height: 20 / 14,
                    ),
                  ),
                )
              : Text(
                  AppStrings.resendIn(Formatters.mmss(secondsLeft)),
                  key: const ValueKey('timer'),
                  style: AppTypography.label.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
        ),
      ],
    );
  }
}
