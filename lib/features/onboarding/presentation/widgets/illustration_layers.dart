import 'dart:ui';

import '../../../../core/constants/app_assets.dart';

/// One SVG layer of the onboarding illustration, expressed as an absolute
/// [Rect] in the 326 x 456 illustration stage.
class IllustrationLayer {
  const IllustrationLayer(this.asset, this.rect);
  final String asset;
  final Rect rect;

  /// Layer defined by percentage insets of the stage (top/right/bottom/left),
  /// with an optional inner overflow inset (percent of the layer box, may be negative).
  factory IllustrationLayer.inset(
    String file, {
    required double t,
    required double r,
    required double b,
    required double l,
    List<double> inner = const [0, 0, 0, 0], // t, r, b, l
  }) {
    final x = stageWidth * l / 100;
    final y = stageHeight * t / 100;
    final w = stageWidth * (100 - l - r) / 100;
    final h = stageHeight * (100 - t - b) / 100;
    return IllustrationLayer(
      '${AppAssets.onboardingDir}/$file',
      Rect.fromLTWH(
        x + w * inner[3] / 100,
        y + h * inner[0] / 100,
        w * (1 - inner[3] / 100 - inner[1] / 100),
        h * (1 - inner[0] / 100 - inner[2] / 100),
      ),
    );
  }

  static const double stageWidth = 326;
  static const double stageHeight = 456;
}

/// Back-to-front layer list (cloud → backdrop → person 2 → person 1).
final List<IllustrationLayer> onboardingIllustrationLayers = [
  IllustrationLayer(
    '${AppAssets.onboardingDir}/cloud.svg',
    const Rect.fromLTWH(0, 0, 315, 255),
  ),
  IllustrationLayer(
    '${AppAssets.onboardingDir}/backdrop.svg',
    const Rect.fromLTWH(59.3846, 8.1538, 226.6129, 229.8947),
  ),
  // Person 2
  IllustrationLayer(
    '${AppAssets.onboardingDir}/p2_bottom.svg',
    const Rect.fromLTWH(186.1071, 183.8486, 111.8784, 211.9496),
  ),
  IllustrationLayer.inset(
    'p2_top_00.svg',
    t: 27.06,
    r: 10.12,
    b: 50.42,
    l: 48.97,
    inner: [0, 0, 0, -0.56],
  ),
  IllustrationLayer.inset(
    'p2_top_01.svg',
    t: 29.82,
    r: 41.37,
    b: 63.2,
    l: 42.68,
  ),
  IllustrationLayer.inset(
    'p2_top_02.svg',
    t: 29.82,
    r: 43.3,
    b: 67.34,
    l: 56.14,
  ),
  IllustrationLayer.inset(
    'p2_top_03.svg',
    t: 31.71,
    r: 43.09,
    b: 67.78,
    l: 55.93,
  ),
  IllustrationLayer.inset(
    'p2_top_04.svg',
    t: 31.82,
    r: 41.16,
    b: 67.29,
    l: 53.99,
  ),
  IllustrationLayer.inset(
    'p2_top_05.svg',
    t: 33.39,
    r: 42.62,
    b: 64.39,
    l: 55.6,
  ),
  IllustrationLayer.inset(
    'p2_top_06.svg',
    t: 32.68,
    r: 41.44,
    b: 67.19,
    l: 54.3,
  ),
  IllustrationLayer.inset(
    'p2_top_07.svg',
    t: 30.5,
    r: 43.51,
    b: 68.83,
    l: 56.35,
  ),
  IllustrationLayer.inset(
    'p2_top_08.svg',
    t: 31.61,
    r: 28.59,
    b: 60.77,
    l: 50.69,
  ),
  IllustrationLayer.inset(
    'p2_top_09.svg',
    t: 22.89,
    r: 27.5,
    b: 73.03,
    l: 64.11,
    inner: [-4.03, 0, 0, -2.74],
  ),
  IllustrationLayer.inset(
    'p2_top_10.svg',
    t: 24.26,
    r: 27.81,
    b: 71.29,
    l: 64.42,
    inner: [-3.7, 0, 0, 0],
  ),
  // Person 1
  IllustrationLayer.inset('p1_00.svg', t: 79.6, r: 72.39, b: 13.02, l: 15.15),
  IllustrationLayer.inset('p1_01.svg', t: 80.95, r: 53.27, b: 13.37, l: 30.44),
  IllustrationLayer.inset(
    'p1_02.svg',
    t: 41.84,
    r: 55.44,
    b: 17.85,
    l: 13.4,
    inner: [0, -0.74, 0, 0],
  ),
  IllustrationLayer.inset('p1_03.svg', t: 23.62, r: 51.28, b: 51.9, l: 11.96),
  IllustrationLayer.inset('p1_04.svg', t: 29.01, r: 49.56, b: 65.04, l: 41.98),
  IllustrationLayer.inset('p1_05.svg', t: 28.79, r: 52.07, b: 67.18, l: 43.72),
  IllustrationLayer.inset('p1_06.svg', t: 26.32, r: 53.91, b: 71.03, l: 45.57),
  IllustrationLayer.inset('p1_07.svg', t: 28.09, r: 53.71, b: 71.44, l: 45.37),
  IllustrationLayer.inset('p1_08.svg', t: 28.19, r: 51.89, b: 70.98, l: 43.56),
  IllustrationLayer.inset('p1_09.svg', t: 29.66, r: 53.27, b: 68.26, l: 45.06),
  IllustrationLayer.inset('p1_10.svg', t: 28.99, r: 52.16, b: 70.88, l: 43.85),
  IllustrationLayer.inset('p1_11.svg', t: 26.95, r: 54.1, b: 72.43, l: 45.77),
  IllustrationLayer.inset(
    'p1_12.svg',
    t: 28.85,
    r: 48.93,
    b: 67.42,
    l: 47.1,
    inner: [0, 0, -4.4, 0],
  ),
];
