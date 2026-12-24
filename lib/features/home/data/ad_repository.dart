import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../domain/ad_banner.dart';
import '../domain/product.dart';

/// Static campaign list; swap for an API-backed source later.
final adBannersProvider = Provider<List<AdBanner>>(
  (_) => const [
    AdBanner(
      id: 'hot',
      eyebrow: 'TASTE OF CORTADO',
      title: 'FRESH BREWS\nEVERY DAY',
      subtitle: 'Skip the wait. Pick up in store.',
      cta: 'Order now',
      image: AppAssets.adHot,
      background: Color(0xFF1F5A40),
      foreground: AppColors.white,
      ctaFill: AppColors.orange,
      category: ProductCategory.hot,
    ),
    AdBanner(
      id: 'iced',
      eyebrow: 'ICED SEASON',
      title: 'COOL DOWN\nIN STYLE',
      subtitle: 'Shaken fresh, served over ice.',
      cta: 'Order iced',
      image: AppAssets.adIced,
      background: Color(0xFF3B9AE1),
      foreground: Color(0xFF0B3558),
      ctaFill: AppColors.green,
      category: ProductCategory.cold,
    ),
    AdBanner(
      id: 'bakery',
      eyebrow: 'FROM THE BAKERY',
      title: 'SWEET TREATS,\nSIPPED RIGHT',
      subtitle: 'Fresh bakes for every cup.',
      cta: 'See bakery',
      image: AppAssets.adBakery,
      background: Color(0xFFD9541A),
      foreground: AppColors.white,
      ctaFill: AppColors.green,
      category: ProductCategory.sweets,
    ),
  ],
);
