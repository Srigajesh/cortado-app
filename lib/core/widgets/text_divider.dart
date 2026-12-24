import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimens.dart';
import '../theme/app_typography.dart';

class TextDivider extends StatelessWidget {
  const TextDivider({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: Divider(height: 1, thickness: 1, color: AppColors.divider),
    );
    return Row(
      children: [
        line,
        const SizedBox(width: AppSpacing.m),
        Text(text, style: AppTypography.bodyDefault),
        const SizedBox(width: AppSpacing.m),
        line,
      ],
    );
  }
}
