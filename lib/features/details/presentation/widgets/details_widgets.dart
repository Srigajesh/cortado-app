import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_header_scaffold.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/sticky_action_bar.dart';

/// Header scaffold + scrolling form body + pinned primary button.
class DetailsPage extends StatelessWidget {
  const DetailsPage({
    super.key,
    required this.title,
    required this.children,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final List<Widget> children;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      resizeToAvoidBottomInset: true,
      body: AppHeaderScaffold(
        title: title,
        bottom: actionLabel == null
            ? null
            : StickyActionBar(
                child: AppButton(label: actionLabel!, onPressed: onAction),
              ),
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.all(AppSpacing.l),
            children: children,
          ),
        ),
      ),
    );
  }
}

class DetailsSection extends StatelessWidget {
  const DetailsSection(this.title, this.child, {super.key});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.h2Semi20),
        const SizedBox(height: AppSpacing.m),
        child,
      ],
    ),
  );
}

/// Selectable list row (address, car…) with optional delete.
class SavedTile extends StatelessWidget {
  const SavedTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
    this.onDelete,
    this.trailingText,
  });
  final String? trailingText;
  final IconData icon;
  final String title, subtitle;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: title,
      builder: (_, _) => AppCard(
        soft: true,
        borderColor: selected ? AppColors.orange : AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.orangeTint,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.orange, size: 22),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.h4,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption,
                  ),
                ],
              ),
            ),
            if (trailingText != null)
              Text(
                trailingText!,
                style: AppTypography.h4.copyWith(color: AppColors.green),
              ),
            if (selected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.orange,
                size: 22,
              ),
            if (onDelete != null)
              IconButton(
                tooltip: 'Delete $title',
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.iconMuted,
                  size: 22,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Single-choice pill row (labels, time slots, seating…).
class ChoiceChips extends StatelessWidget {
  const ChoiceChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelect,
  });
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s,
      children: [
        for (final o in options)
          PressableScale(
            onTap: () => onSelect(o),
            scale: 0.96,
            semanticLabel: o,
            builder: (_, _) => AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: o == selected ? AppColors.green : AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color: o == selected ? AppColors.green : AppColors.border,
                ),
              ),
              child: Text(
                o,
                style: AppTypography.labelBold.copyWith(
                  color: o == selected ? AppColors.white : AppColors.green,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Dashed-style "add" row used under saved lists.
class AddRow extends StatelessWidget {
  const AddRow({super.key, required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: label,
      builder: (_, _) => Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.cardFill,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.add_rounded, color: AppColors.orange),
            const SizedBox(width: 8),
            Text(label, style: AppTypography.labelBold),
          ],
        ),
      ),
    );
  }
}

/// Short explanatory note box.
class InfoNote extends StatelessWidget {
  const InfoNote(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.orangeTint.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.info_outline_rounded,
          size: 20,
          color: AppColors.orange,
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: AppTypography.caption)),
      ],
    ),
  );
}
