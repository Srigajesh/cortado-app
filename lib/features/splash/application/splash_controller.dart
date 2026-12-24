import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_durations.dart';

/// Completes after the minimum splash time. Extend with session restore /
/// remote-config checks; the screen only reacts to completion.
final splashReadyProvider = FutureProvider.autoDispose<void>((ref) async {
  await Future<void>.delayed(AppDurations.splash);
});
