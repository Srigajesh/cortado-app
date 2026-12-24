import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_select_field.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_svg.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/sticky_action_bar.dart';
import '../application/create_account_controller.dart';
import '../application/session_controller.dart';
import '../domain/auth_models.dart';
import 'widgets/avatar_picker.dart';

class CreateAccountScreen extends ConsumerStatefulWidget {
  const CreateAccountScreen({super.key, required this.identity});
  final String identity;

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  bool _genderOpen = false;

  CreateAccountController get _ctrl =>
      ref.read(createAccountControllerProvider(widget.identity).notifier);

  Future<void> _pickGender(Gender? current) async {
    FocusScope.of(context).unfocus();
    setState(() => _genderOpen = true);
    final g = await AppBottomSheet.pickOne<Gender>(
      context,
      title: AppStrings.selectGender,
      selected: current,
      options: [for (final g in Gender.values) (g, g.label)],
    );
    if (!mounted) return;
    setState(() => _genderOpen = false);
    if (g != null) _ctrl.genderChanged(g);
  }

  Future<void> _pickDob(DateTime? current) async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(now.year - 25, 1, 1),
      firstDate: DateTime(1900),
      lastDate: now,
      helpText: AppStrings.dob,
    );
    if (d != null) _ctrl.dobChanged(d);
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final profile = await _ctrl.submit();
    if (profile != null && mounted) {
      ref.read(sessionProvider.notifier).signIn(profile);
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = createAccountControllerProvider(widget.identity);
    final s = ref.watch(provider);

    ref.listen(provider.select((s) => s.message), (_, msg) {
      if (msg == null) return;
      AppSnackbar.show(context, msg);
      _ctrl.clearMessage();
    });

    const step = AppDurations.stagger;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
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
                        0,
                        AppSpacing.l,
                        AppSpacing.xl,
                      ),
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
                          const SizedBox(height: AppSpacing.l),
                          FadeSlideIn(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppStrings.createTitle,
                                  style: AppTypography.h2,
                                ),
                                const SizedBox(height: AppSpacing.s),
                                Text(
                                  AppStrings.createSubtitle,
                                  style: AppTypography.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          FadeSlideIn(
                            delay: step,
                            child: Center(
                              child: AvatarPicker(
                                path: s.avatarPath,
                                onPick: _ctrl.pickAvatar,
                                onRemove: _ctrl.removeAvatar,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          FadeSlideIn(
                            delay: step * 2,
                            child: Column(
                              children: [
                                AppTextField(
                                  label: AppStrings.fullName,
                                  hint: AppStrings.fullNameHint,
                                  errorText: s.nameError,
                                  keyboardType: TextInputType.name,
                                  textInputAction: TextInputAction.done,
                                  onChanged: _ctrl.nameChanged,
                                ),
                                const SizedBox(height: AppSpacing.l),
                                AppSelectField(
                                  label: AppStrings.gender,
                                  placeholder: AppStrings.selectGender,
                                  value: s.gender?.label,
                                  errorText: s.genderError,
                                  isOpen: _genderOpen,
                                  trailing: const AppSvg(
                                    AppAssets.chevronDown,
                                    width: 20,
                                    height: 20,
                                  ),
                                  onTap: () => _pickGender(s.gender),
                                ),
                                const SizedBox(height: AppSpacing.l),
                                AppSelectField(
                                  label: AppStrings.dob,
                                  placeholder: AppStrings.dobHint,
                                  value: s.dob == null
                                      ? null
                                      : Formatters.date(s.dob!),
                                  errorText: s.dobError,
                                  trailing: const AppSvg(
                                    AppAssets.calendar,
                                    width: 20,
                                    height: 20,
                                  ),
                                  onTap: () => _pickDob(s.dob),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              StickyActionBar(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppButton(
                      label: AppStrings.createAccount,
                      isLoading: s.submitting,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: AppSpacing.m),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${AppStrings.createTerms} ',
                            style: AppTypography.caption,
                          ),
                          TextSpan(
                            text: AppStrings.termsPrivacy,
                            style: AppTypography.caption.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
