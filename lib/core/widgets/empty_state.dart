import 'package:material_ui/material_ui.dart';

import '../constants/app_dimens.dart';
import '../theme/app_typography.dart';
import 'fade_slide_in.dart';

/// Centered illustration + title + subtitle for empty screens.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.illustration,
    required this.title,
    required this.subtitle,
  });

  final Widget illustration;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: FadeSlideIn(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              illustration,
              const SizedBox(height: AppSpacing.xl),
              Text(
                title,
                style: AppTypography.h2Semi20,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.m),
              Text(
                subtitle,
                style: AppTypography.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
