import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_background.dart';

class ComingSoonTab extends StatelessWidget {
  const ComingSoonTab({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: AppTypography.h2),
              const SizedBox(height: 8),
              Text(AppStrings.comingSoon, style: AppTypography.bodyLarge),
            ],
          ),
        ),
      ),
    );
  }
}
