import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/details/presentation/address_screens.dart';
import '../../features/details/presentation/car_screens.dart';
import '../../features/details/presentation/card_gift_screens.dart';
import '../../features/details/presentation/order_details_screens.dart';
import '../../features/product/presentation/product_detail_screen.dart';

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
      const authFlow = {
        AppRoutes.splash,
        AppRoutes.onboarding,
        AppRoutes.signIn,
        AppRoutes.verifyOtp,
        AppRoutes.createAccount,
      };
      final inAuth = authFlow.contains(loc);
      if (!signedIn && !inAuth) return AppRoutes.onboarding;
      if (signedIn && inAuth) return AppRoutes.home;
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
      GoRoute(
        path: AppRoutes.productPattern,
        pageBuilder: (c, s) => AppTransitions.slide(
          s,
          ProductDetailScreen(productId: s.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: AppRoutes.addresses,
        pageBuilder: (c, s) => AppTransitions.slide(
          s,
          AddressListScreen(pick: s.uri.queryParameters['pick'] == '1'),
        ),
      ),
      GoRoute(
        path: AppRoutes.addAddress,
        pageBuilder: (c, s) =>
            AppTransitions.slide(s, const AddAddressScreen()),
      ),
      GoRoute(
        path: AppRoutes.cars,
        pageBuilder: (c, s) => AppTransitions.slide(
          s,
          CarListScreen(pick: s.uri.queryParameters['pick'] == '1'),
        ),
      ),
      GoRoute(
        path: AppRoutes.addCar,
        pageBuilder: (c, s) => AppTransitions.slide(s, const AddCarScreen()),
      ),
      GoRoute(
        path: AppRoutes.addCard,
        pageBuilder: (c, s) => AppTransitions.slide(s, const AddCardScreen()),
      ),
      GoRoute(
        path: AppRoutes.giftCards,
        pageBuilder: (c, s) => AppTransitions.slide(s, const GiftCardsScreen()),
      ),
      GoRoute(
        path: AppRoutes.deliveryDetails,
        pageBuilder: (c, s) =>
            AppTransitions.slide(s, const DeliveryDetailsScreen()),
      ),
      GoRoute(
        path: AppRoutes.pickupDetails,
        pageBuilder: (c, s) =>
            AppTransitions.slide(s, const PickupDetailsScreen()),
      ),
      GoRoute(
        path: AppRoutes.carDetails,
        pageBuilder: (c, s) =>
            AppTransitions.slide(s, const CarPickupDetailsScreen()),
      ),
      GoRoute(
        path: AppRoutes.dineInDetails,
        pageBuilder: (c, s) =>
            AppTransitions.slide(s, const DineInDetailsScreen()),
      ),
    ],
  );
});
