import 'package:material_ui/material_ui.dart';

/// Percent-based crop of a (sprite) image inside its box. Mirrors how the
/// design places photos: size and offset are percentages of the visible box.
class ImageCrop {
  const ImageCrop({
    required this.width,
    required this.height,
    this.left = 0,
    this.top = 0,
  });
  final double width, height, left, top;
}

class CroppedImage extends StatelessWidget {
  const CroppedImage(
    this.asset, {
    super.key,
    required this.crop,
    this.cacheWidth,
  });
  final String asset;
  final ImageCrop crop;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth, h = c.maxHeight;
        return ClipRect(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: w * crop.left / 100,
                top: h * crop.top / 100,
                width: w * crop.width / 100,
                height: h * crop.height / 100,
                child: Image.asset(
                  asset,
                  fit: BoxFit.fill,
                  cacheWidth: cacheWidth,
                  excludeFromSemantics: true,
                  filterQuality: FilterQuality.medium,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
