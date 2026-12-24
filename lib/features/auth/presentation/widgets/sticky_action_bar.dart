import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';

/// Frosted bottom action area pinned above the keyboard-safe inset.
class StickyActionBar extends StatelessWidget {
  const StickyActionBar({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.stickyFill,
        borderRadius: AppRadius.sheetTop,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A1A3326),
            offset: Offset(0, -6),
            blurRadius: 24,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.l,
          AppSpacing.l,
          AppSpacing.l,
          inset > 0 ? inset : AppSpacing.xl,
        ),
        child: child,
      ),
    );
  }
}
