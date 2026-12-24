import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../domain/cafe.dart';

/// Static café list; replace with an API-backed repository later.
final cafesProvider = Provider<List<Cafe>>(
  (_) => const [
    Cafe(
      id: 'askar',
      name: 'CORTADO - Askar',
      branchLabel: 'Askar Branch',
      address: 'Askar, Southern Governorate',
      phone: '+973 33651762',
      image: AppAssets.cafeAskar,
      services: ['Dine-in', 'Car-pickup', 'Take-away'],
    ),
    Cafe(
      id: 'seef',
      name: 'CORTADO - Seef',
      branchLabel: 'Seef Branch',
      address: 'Al Seef District, Manama',
      phone: '+973 33651762',
      image: AppAssets.cafeSeef,
      services: ['Delivery', 'Take-away'],
    ),
    Cafe(
      id: 'rifa',
      name: 'CORTADO - Rifa',
      branchLabel: 'Riffa Branch',
      address: 'Riffa, Southern Governorate',
      phone: '+973 33651762',
      image: AppAssets.cafeRifa,
      services: ['Take-away', 'Dine-in', 'Delivery'],
    ),
  ],
);
