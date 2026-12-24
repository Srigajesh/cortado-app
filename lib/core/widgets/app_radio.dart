import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_durations.dart';

/// 20px radio dot with animated selection.
class AppRadio extends StatelessWidget {
  const AppRadio({super.key, required this.selected});
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDurations.fast,
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.fieldFill,
        border: Border.all(
          color: selected ? AppColors.orange : AppColors.fieldBorder,
          width: selected ? 2 : 1,
        ),
      ),
      child: AnimatedScale(
        scale: selected ? 1 : 0,
        duration: AppDurations.fast,
        curve: AppCurves.bounce,
        child: Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: AppColors.orange,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
