import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_shadows.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../menu/application/menu_controller.dart';
import '../../../shell/application/shell_controller.dart';
import '../../data/ad_repository.dart';
import '../../domain/ad_banner.dart';

/// Swipeable promo banners with page dots; auto-advances until touched.
class AdCarousel extends ConsumerStatefulWidget {
  const AdCarousel({super.key});

  static const double height = 176;

  @override
  ConsumerState<AdCarousel> createState() => _AdCarouselState();
}

class _AdCarouselState extends ConsumerState<AdCarousel> {
  final _controller = PageController(viewportFraction: 0.92);
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _startAuto();
  }

  void _startAuto() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!_controller.hasClients) return;
      final count = ref.read(adBannersProvider).length;
      final next = (_page + 1) % count;
      _controller.animateToPage(
        next,
        duration: AppDurations.slow,
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _open(AdBanner ad) {
    final menu = ref.read(menuCategoryProvider.notifier);
    menu.select(ad.category);
    ref.read(shellIndexProvider.notifier).select(ShellTab.menu);
  }

  @override
  Widget build(BuildContext context) {
    final ads = ref.watch(adBannersProvider);
    return Column(
      children: [
        SizedBox(
          height: AdCarousel.height,
          child: NotificationListener<ScrollStartNotification>(
            // A manual swipe restarts the 5s auto-advance countdown.
            onNotification: (n) {
              if (n.dragDetails != null) _startAuto();
              return false;
            },
            child: PageView.builder(
              controller: _controller,
              clipBehavior: Clip.none,
              physics: const BouncingScrollPhysics(),
              itemCount: ads.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) => AnimatedBuilder(
                animation: _controller,
                builder: (_, child) {
                  var t = 0.0;
                  if (_controller.position.haveDimensions) {
                    t = ((_controller.page ?? _page) - i)
                        .abs()
                        .clamp(0, 1)
                        .toDouble();
                  } else {
                    t = i == 0 ? 0 : 1;
                  }
                  return Transform.scale(
                    scale: 1 - 0.05 * t,
                    child: Opacity(opacity: 1 - 0.25 * t, child: child),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: _AdCard(ad: ads[i], onTap: () => _open(ads[i])),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < ads.length; i++)
              AnimatedContainer(
                duration: AppDurations.normal,
                curve: Curves.easeOut,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _page ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == _page ? AppColors.orange : AppColors.border,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _AdCard extends StatelessWidget {
  const _AdCard({required this.ad, required this.onTap});
  final AdBanner ad;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: '${ad.eyebrow} ${ad.cta}',
      builder: (_, _) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: AppShadows.tinted(ad.background, strength: 0.9),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: LayoutBuilder(
            builder: (_, c) => Stack(
              fit: StackFit.expand,
              children: [
                // Full-bleed campaign artwork (2:1); products sit on the right.
                Image.asset(
                  ad.image,
                  fit: BoxFit.cover,
                  alignment: Alignment.centerRight,
                  cacheWidth: 900,
                ),
                // Left copy lives on the artwork's empty half; no scrim so the
                // original colours stay true.
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 0, 16),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: SizedBox(
                      width: c.maxWidth * 0.46,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ad.eyebrow,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelSmall.copyWith(
                              color: ad.foreground.withValues(alpha: 0.8),
                              fontSize: 10,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ad.title,
                            maxLines: 2,
                            style: AppTypography.display18.copyWith(
                              color: ad.foreground,
                              fontSize: 15,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _CtaPill(label: ad.cta, fill: ad.ctaFill),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CtaPill extends StatelessWidget {
  const _CtaPill({required this.label, required this.fill});
  final String label;
  final Color fill;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      padding: const EdgeInsets.only(left: 14, right: 8),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 4),
            blurRadius: 8,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.button.copyWith(
                fontSize: 11,
                color: AppColors.white,
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Icon(
            Icons.arrow_forward_rounded,
            size: 16,
            color: AppColors.white,
          ),
        ],
      ),
    );
  }
}
