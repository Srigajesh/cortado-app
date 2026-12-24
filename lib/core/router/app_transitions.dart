import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_durations.dart';

/// Page transition builders used by the router.
abstract final class AppTransitions {
  static CustomTransitionPage<void> fade(GoRouterState state, Widget child) =>
      CustomTransitionPage<void>(
        key: state.pageKey,
        child: child,
        transitionDuration: AppDurations.page,
        reverseTransitionDuration: AppDurations.normal,
        transitionsBuilder: (_, a, _, c) => FadeTransition(
          opacity: CurvedAnimation(parent: a, curve: AppCurves.standard),
          child: c,
        ),
      );

  /// Slide from the right with a fade; the outgoing page parallaxes left.
  static CustomTransitionPage<void> slide(
    GoRouterState state,
    Widget child,
  ) => CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppDurations.page,
    reverseTransitionDuration: AppDurations.normal,
    transitionsBuilder: (_, a, secondary, c) {
      final curved = CurvedAnimation(parent: a, curve: AppCurves.emphasized);
      final out = CurvedAnimation(parent: secondary, curve: AppCurves.standard);
      return SlideTransition(
        position: Tween(
          begin: Offset.zero,
          end: const Offset(-0.18, 0),
        ).animate(out),
        child: FadeTransition(
          opacity: Tween<double>(begin: 1, end: 0.6).animate(out),
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0.25, 0),
              end: Offset.zero,
            ).animate(curved),
            child: FadeTransition(opacity: curved, child: c),
          ),
        ),
      );
    },
  );
}
