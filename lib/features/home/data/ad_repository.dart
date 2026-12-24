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
      id: 'iced',
      eyebrow: 'ICED SEASON',
      title: 'COOL DOWN\nIN STYLE',
      subtitle: 'Our iced favourites, shaken fresh.',
      cta: 'Order iced',
      image: AppAssets.adIced,
      background: Color(0xFFBFD9C8),
      foreground: AppColors.green,
      ctaFill: AppColors.green,
      category: ProductCategory.cold,
    ),
    AdBanner(
      id: 'hot',
      eyebrow: 'FRESH BREWS',
      title: 'HOT COFFEE,\nREADY WHEN\nYOU ARE',
      subtitle: 'Skip the wait. Pick up in store.',
      cta: 'Order hot',
      image: AppAssets.adHot,
      background: Color(0xFFF07A2A),
      foreground: AppColors.white,
      ctaFill: AppColors.green,
      category: ProductCategory.hot,
    ),
    AdBanner(
      id: 'sweet',
      eyebrow: 'FROM THE BAKERY',
      title: 'SWEET\nTREATS',
      subtitle: 'The perfect pair for your cup.',
      cta: 'See bakery',
      image: AppAssets.adSweet,
      background: Color(0xFFF8CDB4),
      foreground: AppColors.green,
      ctaFill: AppColors.orange,
      category: ProductCategory.sweets,
    ),
    AdBanner(
      id: 'brew',
      eyebrow: 'BREW AT HOME',
      title: 'GEAR UP\nYOUR\nROUTINE',
      subtitle: 'Grinders, brewers and scales.',
      cta: 'Shop now',
      image: AppAssets.adBrew,
      background: Color(0xFFF7C948),
      foreground: AppColors.green,
      ctaFill: AppColors.green,
    ),
  ],
);
