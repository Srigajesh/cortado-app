import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart' show ValueNotifier;

import '../../features/auth/application/session_controller.dart';
import '../../features/auth/presentation/create_account_screen.dart';
import '../../features/auth/presentation/otp_screen.dart';
import '../../features/auth/presentation/sign_in_screen.dart';
import '../../features/orders/presentation/orders_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import 'app_routes.dart';
import 'app_transitions.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  // Re-evaluate redirects whenever the session changes (sign-in / sign-out).
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final signedIn = ref.read(sessionProvider) != null;
      final loc = state.matchedLocation;
      if (!signedIn && loc == AppRoutes.home) return AppRoutes.onboarding;
      if (signedIn && loc != AppRoutes.home && loc != AppRoutes.orders) {
        return AppRoutes.home;
      }
      if (!signedIn && loc == AppRoutes.orders) return AppRoutes.onboarding;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (c, s) => AppTransitions.fade(s, const SplashScreen()),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (c, s) => AppTransitions.fade(s, const OnboardingScreen()),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        pageBuilder: (c, s) => AppTransitions.slide(s, const SignInScreen()),
      ),
      GoRoute(
        path: AppRoutes.verifyOtp,
        pageBuilder: (c, s) => AppTransitions.slide(
          s,
          OtpScreen(phone: (s.extra as String?) ?? ''),
        ),
      ),
      GoRoute(
        path: AppRoutes.createAccount,
        pageBuilder: (c, s) => AppTransitions.slide(
          s,
          CreateAccountScreen(identity: (s.extra as String?) ?? ''),
        ),
      ),
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (c, s) => AppTransitions.fade(s, const MainShell()),
      ),
      GoRoute(
        path: AppRoutes.orders,
        pageBuilder: (c, s) => AppTransitions.slide(s, const OrdersScreen()),
      ),
    ],
  );
});
