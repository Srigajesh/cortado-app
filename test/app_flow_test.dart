import 'package:cortado_app/app/app.dart';
import 'package:cortado_app/core/constants/app_strings.dart';
import 'package:cortado_app/core/widgets/pressable_scale.dart';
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
    expect(find.text(AppStrings.branchName), findsOneWidget);
    expect(find.text('Ice Spanish'), findsOneWidget);
    await t.tap(find.text(AppStrings.quickReorder));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    await t.tap(
      find.descendant(
        of: find.byType(ProductCard).first,
        matching: find.byType(PressableScale),
      ),
    );
    await t.pump();
    expect(find.text(AppStrings.added('Black Berry')), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 5));
    await t.pumpAndSettle();

    // Profile → sign out
    await t.tap(find.text(AppStrings.navProfile));
    await t.pumpAndSettle();
    expect(find.text('Zayn Ahmed'), findsOneWidget);
    await t.tap(find.text(AppStrings.signOut));
    await t.pumpAndSettle();
    expect(find.text(AppStrings.onboardingHeadline), findsOneWidget);

    // Log in again with the same number → straight to Home
    await t.tap(find.text(AppStrings.getStarted));
    await t.pumpAndSettle();
    await _signIn(t, '12345678');
    await _verify(t, '1111');
    expect(find.text(AppStrings.branchName), findsOneWidget);

    // Unmount so autoDispose providers (promo countdown) cancel their timers.
    await t.pumpWidget(const SizedBox());
    await t.pump();
  });

  for (final size in const [Size(320, 568), Size(430, 932)]) {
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
