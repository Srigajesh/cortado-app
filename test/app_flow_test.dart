import 'package:cortado_app/app/app.dart';
import 'package:cortado_app/core/constants/app_strings.dart';
import 'package:cortado_app/core/widgets/app_back_button.dart';
import 'package:cortado_app/core/widgets/pressable_scale.dart';
import 'package:cortado_app/features/cart/presentation/cart_screen.dart';
import 'package:cortado_app/features/profile/presentation/profile_tab.dart';
import 'package:cortado_app/features/menu/presentation/widgets/menu_filter_chips.dart';
import 'package:cortado_app/features/home/presentation/widgets/product_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _pumpApp(WidgetTester t, Size size) async {
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  await t.pumpWidget(const ProviderScope(child: CortadoApp()));
  await t.pump(const Duration(seconds: 3));
  await t.pumpAndSettle();
}

Future<void> _signIn(WidgetTester t, String phone) async {
  await t.enterText(find.byType(TextField).first, phone);
  await t.pump();
  await t.tap(find.text(AppStrings.continueLabel));
  await t.pump(const Duration(seconds: 1));
  await t.pumpAndSettle();
}

Future<void> _verify(WidgetTester t, String code) async {
  await t.enterText(find.byType(TextField), code);
  await t.pump(const Duration(seconds: 1));
  await t.pumpAndSettle();
}

Future<void> _createAccount(WidgetTester t) async {
  await t.enterText(find.byType(TextField), 'Zayn Ahmed');
  await t.ensureVisible(find.text(AppStrings.selectGender));
  await t.tap(find.text(AppStrings.selectGender));
  await t.pumpAndSettle();
  await t.tap(find.text('Female').last);
  await t.pumpAndSettle();
  await t.ensureVisible(find.text(AppStrings.dobHint));
  await t.tap(find.text(AppStrings.dobHint));
  await t.pumpAndSettle();
  await t.tap(find.text('OK'));
  await t.pumpAndSettle();
  await t.ensureVisible(find.text(AppStrings.createAccount));
  await t.tap(find.text(AppStrings.createAccount));
  await t.pump(const Duration(seconds: 1));
  await t.pumpAndSettle();
}

void main() {
  for (final size in const [Size(390, 844), Size(320, 568), Size(430, 932)]) {
    testWidgets('splash → onboarding → sign in @ $size', (t) async {
      await _pumpApp(t, size);
      expect(find.text(AppStrings.onboardingHeadline), findsOneWidget);
      expect(t.takeException(), isNull);
      await t.tap(find.text(AppStrings.getStarted));
      await t.pumpAndSettle();
      expect(find.text(AppStrings.signInTitle), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('phone validation', (t) async {
    await _pumpApp(t, const Size(390, 844));
    await t.tap(find.textContaining(AppStrings.signInLink, findRichText: true));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.continueLabel));
    await t.pump();
    expect(find.text(AppStrings.phoneInvalid), findsOneWidget);
  });

  testWidgets('product detail options + order setup sheet', (t) async {
    await _pumpApp(t, const Size(390, 844));
    await t.tap(find.text(AppStrings.getStarted));
    await t.pumpAndSettle();
    await _signIn(t, '55512345');
    await _verify(t, '4729');
    await _createAccount(t);

    // Order setup: Dine In isn't offered at Seef → café switches to Askar.
    await t.tap(find.text('Seef Branch'));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.orderSetupTitle), findsOneWidget);
    await t.tap(find.text('Dine In'));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.notAvailableFor('Dine In')), findsWidgets);
    await t.tap(find.text(AppStrings.confirm));
    await t.pumpAndSettle();
    expect(find.text('Askar Branch'), findsOneWidget);

    // Product card → detail → pick options → add
    await t.tap(find.text('Ice Spanish'));
    await t.pumpAndSettle();
    expect(find.text('Size'), findsOneWidget);
    for (final o in ['Large  +0.8', 'Oat  +0.3']) {
      await t.ensureVisible(find.text(o));
      await t.pump(const Duration(milliseconds: 300));
      await t.drag(find.byType(CustomScrollView).first, const Offset(0, -120));
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(find.text(o));
      await t.pump(const Duration(milliseconds: 300));
    }
    await t.pump();
    await t.tap(find.textContaining(AppStrings.addToCart));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.added('Ice Spanish')), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 5));
    await t.pumpAndSettle();

    await t.tap(find.text(AppStrings.navCart));
    await t.pumpAndSettle();
    expect(find.text('Large · Oat'), findsOneWidget);
    expect(find.text('Eat at the Café'), findsOneWidget);

    await t.pumpWidget(const SizedBox());
    await t.pump();
  });

  testWidgets('inner pages: gift card, car, address, card, details', (t) async {
    await _pumpApp(t, const Size(390, 844));
    await t.tap(find.text(AppStrings.getStarted));
    await t.pumpAndSettle();
    await _signIn(t, '55598765');
    await _verify(t, '4729');
    await _createAccount(t);

    Future<void> settleSnack() async {
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 5));
      await t.pumpAndSettle();
    }

    Future<void> back() async {
      await t.tap(find.byType(AppBackButton).first);
      await t.pumpAndSettle();
    }

    await t.tap(find.text(AppStrings.navProfile));
    await t.pumpAndSettle();

    // Gift cards: bad code, then a valid one
    await t.tap(find.text(AppStrings.giftCards));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField).first, 'NOPE');
    await t.tap(find.text(AppStrings.redeem));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.giftCodeInvalid), findsOneWidget);
    await t.enterText(find.byType(TextField).first, 'gift25');
    await t.tap(find.text(AppStrings.redeem));
    await t.pumpAndSettle();
    expect(find.text('BHD 25.0'), findsWidgets);
    await settleSnack();
    await back();

    // Cars: validation, then save
    await t.tap(find.text(AppStrings.manageCars));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.addCar));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.saveCar));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.fieldRequired), findsNWidgets(3));
    await t.enterText(find.byType(TextField).at(0), 'Toyota');
    await t.enterText(find.byType(TextField).at(1), 'Camry');
    await t.enterText(find.byType(TextField).at(2), '123456');
    await t.tap(find.text(AppStrings.saveCar));
    await t.pumpAndSettle();
    expect(find.text('Toyota Camry'), findsOneWidget);
    await settleSnack();
    await back();

    // Address: validation
    await t.tap(find.text(AppStrings.manageAddress));
    await t.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    await t.tap(find.text(AppStrings.addAddress));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.saveAddress));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.fieldRequired), findsNWidgets(4));
    await back();
    await back();

    // Add card from the cart
    await t.tap(find.text(AppStrings.navHome));
    await t.pumpAndSettle();
    final add = find
        .descendant(
          of: find.byType(ProductCard).first,
          matching: find.byType(PressableScale),
        )
        .last;
    await t.ensureVisible(add);
    await t.pumpAndSettle();
    await t.tap(add);
    await t.pump();
    await settleSnack();
    await t.tap(find.text(AppStrings.navCart));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Pickup details'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(CartScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Pickup details'));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.pickupTime), findsOneWidget);
    await t.tap(find.text('30 min'));
    await t.pump();
    await t.tap(find.text(AppStrings.done));
    await t.pumpAndSettle();
    expect(find.textContaining('Pickup 30 min'), findsOneWidget);

    await t.pumpWidget(const SizedBox());
    await t.pump();
  });

  testWidgets('sign up → home → cart → sign out → log in again', (t) async {
    await _pumpApp(t, const Size(390, 844));
    await t.tap(find.text(AppStrings.getStarted));
    await t.pumpAndSettle();

    // Sign in → OTP
    await _signIn(t, '12345678');
    expect(find.text(AppStrings.otpTitle), findsOneWidget);
    expect(find.textContaining('+973 1234 5678'), findsOneWidget);

    // Wrong code shows an error
    await _verify(t, '0000');
    expect(find.text(AppStrings.otpInvalid), findsOneWidget);

    // Correct code → new user → Create account
    await _verify(t, '4729');
    expect(find.text(AppStrings.createTitle), findsOneWidget);

    // Validation first
    await t.tap(find.text(AppStrings.createAccount));
    await t.pump();
    expect(find.text(AppStrings.nameRequired), findsOneWidget);
    expect(find.text(AppStrings.genderRequired), findsOneWidget);
    expect(find.text(AppStrings.dobRequired), findsOneWidget);

    await t.enterText(find.byType(TextField), 'Zayn Ahmed');
    await t.tap(find.text(AppStrings.selectGender));
    await t.pumpAndSettle();
    await t.tap(find.text('Female').last);
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.dobHint));
    await t.pumpAndSettle();
    await t.tap(find.text('OK'));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.createAccount));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();

    // Home
    expect(find.text('Seef Branch'), findsOneWidget);
    expect(find.text('Ice Spanish'), findsOneWidget);
    await t.tap(find.text(AppStrings.quickReorder));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    final addBtn = find
        .descendant(
          of: find.byType(ProductCard).first,
          matching: find.byType(PressableScale),
        )
        .last;
    await t.ensureVisible(addBtn);
    await t.pumpAndSettle();
    await t.tap(addBtn);
    await t.pump();
    expect(find.text(AppStrings.added('Solo Espresso')), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 5));
    await t.pumpAndSettle();

    // Home header follows the selected café
    await t.tap(find.text(AppStrings.navBranches));
    await t.pumpAndSettle();
    expect(find.text('CORTADO - ASKAR'), findsOneWidget);
    await t.tap(find.text('CORTADO - ASKAR'));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.navHome));
    await t.pumpAndSettle();
    expect(find.text('Askar Branch'), findsOneWidget);

    // Cart → promo → checkout → Orders
    await t.tap(find.text(AppStrings.navCart));
    await t.pumpAndSettle();
    expect(find.text('Solo Espresso'), findsOneWidget);
    expect(find.text(AppStrings.cartEmptyTitle), findsNothing);
    await t.enterText(
      find
          .descendant(
            of: find.byType(CartScreen),
            matching: find.byType(TextField),
          )
          .at(1),
      'BADCODE',
    );
    await t.drag(find.byType(CartScreen), const Offset(0, -400));
    await t.pumpAndSettle();
    await t.pumpAndSettle();
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 5));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.apply));
    await t.pump(const Duration(seconds: 1));
    expect(find.text(AppStrings.promoInvalid), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 5));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.proceedCheckout));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.myOrders.toUpperCase()), findsOneWidget);
    expect(find.text(AppStrings.statusPending), findsOneWidget);
    expect(find.text('#162432'), findsOneWidget);

    // Cancel the pending order
    await t.pump(const Duration(seconds: 6));
    await t.tap(find.text(AppStrings.cancel));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.cancelOrderYes));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.statusCancelled), findsOneWidget);
    expect(find.text(AppStrings.reorderCaps), findsOneWidget);

    // Re-order refills the cart
    await t.tap(find.text(AppStrings.reorderCaps));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(find.text('Solo Espresso'), findsWidgets);
    await t.pump(const Duration(seconds: 6));

    // Profile → log out (sheet + confirm)
    await t.tap(find.text(AppStrings.navProfile));
    await t.pumpAndSettle();
    expect(find.text('ZAYN AHMED'), findsOneWidget);
    await t.drag(find.byType(ProfileTab), const Offset(0, -400));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.logoutDelete));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.logOut));
    await t.pumpAndSettle();
    await t.tap(find.text(AppStrings.logOut).last);
    await t.pumpAndSettle();
    expect(find.text(AppStrings.onboardingHeadline), findsOneWidget);

    // Log in again with the same number → straight to Home
    await t.tap(find.text(AppStrings.getStarted));
    await t.pumpAndSettle();
    await _signIn(t, '12345678');
    await _verify(t, '1111');
    expect(find.text('Seef Branch'), findsOneWidget);

    // Unmount so autoDispose providers (promo countdown) cancel their timers.
    await t.pumpWidget(const SizedBox());
    await t.pump();
  });

  for (final size in const [Size(320, 568), Size(430, 932)]) {
    testWidgets('empty cart / empty orders / profile / branches @ $size', (
      t,
    ) async {
      await _pumpApp(t, size);
      await t.tap(find.text(AppStrings.getStarted));
      await t.pumpAndSettle();
      await _signIn(t, '12345678');
      await _verify(t, '1111');
      await _createAccount(t);
      // Ad carousel: swipe to the next banner, CTA opens the menu
      expect(find.text('TASTE OF CORTADO'), findsOneWidget);
      await t.drag(find.text('TASTE OF CORTADO'), const Offset(-250, 0));
      await t.pumpAndSettle();
      expect(find.text('ICED SEASON'), findsOneWidget);
      expect(t.takeException(), isNull);
      // Menu: category tile → items, tile again → Brewing Products
      await t.tap(find.text(AppStrings.catCold));
      await t.pumpAndSettle();
      expect(find.text('18 items'), findsOneWidget);
      expect(t.takeException(), isNull);
      await t.scrollUntilVisible(
        find.text(AppStrings.catMerch),
        80,
        scrollable: find.descendant(
          of: find.byType(MenuFilterChips),
          matching: find.byType(Scrollable),
        ),
      );
      await t.pump(const Duration(milliseconds: 600));
      await t.tap(find.text(AppStrings.catMerch));
      await t.pumpAndSettle();
      expect(find.text('11 items'), findsOneWidget);
      expect(find.text('Manual Coffee Grinder'), findsOneWidget);
      await t.drag(find.byType(MenuFilterChips), const Offset(800, 0));
      await t.pump(const Duration(milliseconds: 600));
      await t.ensureVisible(find.text(AppStrings.catAll));
      await t.pump(const Duration(milliseconds: 600));
      await t.tap(find.text(AppStrings.catAll));
      await t.pumpAndSettle();
      await t.pump(const Duration(milliseconds: 600));
      expect(find.text('68 items'), findsOneWidget);
      expect(t.takeException(), isNull);
      await t.tap(find.byType(AppBackButton).last);
      await t.pumpAndSettle();
      for (final tab in [AppStrings.navBranches, AppStrings.navCart]) {
        await t.tap(find.text(tab));
        await t.pumpAndSettle();
        expect(t.takeException(), isNull, reason: tab);
      }
      expect(find.text(AppStrings.cartEmptyTitle), findsOneWidget);
      await t.tap(find.text(AppStrings.addItems));
      await t.pumpAndSettle();
      expect(find.text('Seef Branch'), findsOneWidget);
      await t.tap(find.text(AppStrings.navProfile));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      await t.drag(find.byType(ProfileTab), const Offset(0, -300));
      await t.pumpAndSettle();
      await t.tap(find.text(AppStrings.myOrders));
      await t.pumpAndSettle();
      expect(find.text(AppStrings.noOrders), findsOneWidget);
      expect(t.takeException(), isNull);
      await t.tap(find.text(AppStrings.orderNowButton));
      await t.pumpAndSettle();
      expect(find.text('Seef Branch'), findsOneWidget);
      await t.pumpWidget(const SizedBox());
      await t.pump();
    });

    testWidgets('create account + home render without overflow @ $size', (
      t,
    ) async {
      await _pumpApp(t, size);
      await t.tap(find.text(AppStrings.getStarted));
      await t.pumpAndSettle();
      await _signIn(t, '12345678');
      await _verify(t, '4729');
      expect(t.takeException(), isNull);
      expect(find.text(AppStrings.createTitle), findsOneWidget);
    });
  }
}
