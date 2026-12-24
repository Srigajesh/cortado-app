import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../auth/domain/auth_models.dart';

/// Avatar, name, tier badge, and the "verify your account" banner.
class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({
    super.key,
    required this.user,
    required this.onVerify,
  });
  final UserProfile? user;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      soft: true,
      child: Column(
        children: [
          Row(
            children: [
              ClipOval(
                child: SizedBox.square(
                  dimension: 56,
                  child: ColoredBox(
                    color: AppColors.divider,
                    child: user?.avatarPath != null
                        ? Image.file(
                            File(user!.avatarPath!),
                            fit: BoxFit.cover,
                            cacheWidth: 200,
                          )
                        : const Icon(
                            Icons.person_rounded,
                            size: 32,
                            color: AppColors.textSecondary,
                          ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (user?.fullName ?? '').toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.display16.copyWith(
                        color: AppColors.green,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.divider,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        AppStrings.bronzeMember,
                        style: AppTypography.labelSmall,
                      ),
                    ),
                  ],
                ),
              ),
              const AppSvg(AppAssets.listChevron, width: 20, height: 20),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          Container(
            padding: const EdgeInsets.all(AppSpacing.m),
            decoration: BoxDecoration(
              color: const Color(0xFFE7ECEA),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const AppSvg(AppAssets.checkCircle, width: 24, height: 24),
                const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.verifyTitle,
                        style: AppTypography.labelSmall,
                      ),
                      Text(
                        AppStrings.verifySubtitle,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s),
                SizedBox(
                  width: 108,
                  child: AppButton(
                    label: AppStrings.verifyNow,
                    compact: true,
                    onPressed: onVerify,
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
