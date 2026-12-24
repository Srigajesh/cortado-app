import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({super.key, this.size = 22, this.color = AppColors.white});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CircularProgressIndicator(strokeWidth: 2.4, color: color),
  );
}
