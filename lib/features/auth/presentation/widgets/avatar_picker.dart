import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';

/// 120px circular avatar with camera badge; opens a source sheet on tap.
class AvatarPicker extends StatelessWidget {
  const AvatarPicker({
    super.key,
    required this.path,
    required this.onPick,
    required this.onRemove,
  });

  final String? path;
  final ValueChanged<ImageSource> onPick;
  final VoidCallback onRemove;

  Future<void> _open(BuildContext context) async {
    await AppBottomSheet.show<void>(
      context,
      title: AppStrings.profilePhotoOptional,
      child: Column(
        children: [
          OptionTile(
            label: AppStrings.takePhoto,
            icon: Icons.photo_camera_outlined,
            onTap: () {
              Navigator.of(context).pop();
              onPick(ImageSource.camera);
            },
          ),
          OptionTile(
            label: AppStrings.chooseGallery,
            icon: Icons.photo_library_outlined,
            onTap: () {
              Navigator.of(context).pop();
              onPick(ImageSource.gallery);
            },
          ),
          if (path != null)
            OptionTile(
              label: AppStrings.removePhoto,
              icon: Icons.delete_outline_rounded,
              destructive: true,
              onTap: () {
                Navigator.of(context).pop();
                onRemove();
              },
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PressableScale(
          onTap: () => _open(context),
          semanticLabel: AppStrings.profilePhotoOptional,
          builder: (_, _) => SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: ClipOval(
                    child: ColoredBox(
                      color: AppColors.divider,
                      child: AnimatedSwitcher(
                        duration: AppDurations.normal,
                        child: path == null
                            ? const Icon(
                                Icons.person_rounded,
                                key: ValueKey('empty'),
                                size: 64,
                                color: AppColors.textSecondary,
                              )
                            : Image.file(
                                File(path!),
                                key: ValueKey(path),
                                fit: BoxFit.cover,
                                cacheWidth: 360,
                              ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 84,
                  top: 84,
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.orange,
                      shape: BoxShape.circle,
                    ),
                    child: const AppSvg(
                      AppAssets.camera,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.profilePhotoOptional,
          style: AppTypography.caption.copyWith(fontSize: 13, height: 18 / 13),
        ),
      ],
    );
  }
}
