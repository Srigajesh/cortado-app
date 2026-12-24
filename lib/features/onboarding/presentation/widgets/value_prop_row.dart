import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_svg.dart';

class ValuePropRow extends StatelessWidget {
  const ValuePropRow(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppSvg(
          AppAssets.bulletDot,
          width: AppSizes.iconSm,
          height: AppSizes.iconSm,
        ),
        const SizedBox(width: AppSpacing.m),
        Flexible(child: Text(text, style: AppTypography.bodyMedium)),
      ],
    );
  }
}
