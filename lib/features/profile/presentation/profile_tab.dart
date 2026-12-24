import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../auth/application/session_controller.dart';
import '../../cart/application/cart_controller.dart';
import '../../shell/presentation/main_shell.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider);
    return AppBackground(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.xl),
              ClipOval(
                child: SizedBox.square(
                  dimension: 96,
                  child: ColoredBox(
                    color: AppColors.divider,
                    child: user?.avatarPath != null
                        ? Image.file(
                            File(user!.avatarPath!),
                            fit: BoxFit.cover,
                            cacheWidth: 300,
                          )
                        : const Icon(
                            Icons.person_rounded,
                            size: 52,
                            color: AppColors.textSecondary,
                          ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.l),
              Text(user?.fullName ?? '', style: AppTypography.h2),
              const SizedBox(height: 4),
              Text(
                user == null
                    ? ''
                    : '${user.gender.label} · ${Formatters.date(user.dateOfBirth)}',
                style: AppTypography.bodyLarge,
              ),
              const Spacer(),
              AppButton(
                label: AppStrings.signOut,
                onPressed: () {
                  ref.read(cartProvider.notifier).clear();
                  ref.read(shellIndexProvider.notifier).select(0);
                  ref.read(sessionProvider.notifier).signOut();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
