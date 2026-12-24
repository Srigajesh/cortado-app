import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/api_config.dart';
import '../../../core/constants/app_strings.dart';
import '../data/auth_repository.dart';
import '../domain/auth_models.dart';

enum SignInMethod { phone, google, apple }

/// Immutable sign-in UI state.
class SignInState {
  const SignInState({
    this.phone = '',
    this.showError = false,
    this.loading,
    this.message,
  });

  final String phone;
  final bool showError;
  final SignInMethod? loading;

  /// One-shot error message for the UI (cleared via [SignInController.clearMessage]).
  final String? message;

  bool get isValid =>
      phone.length >= ApiConfig.phoneMinDigits &&
      phone.length <= ApiConfig.phoneMaxDigits;
  bool get isBusy => loading != null;
  String? get phoneError =>
      showError && !isValid ? AppStrings.phoneInvalid : null;
  String get e164 => '${ApiConfig.defaultDialCode}$phone';

  SignInState copyWith({
    String? phone,
    bool? showError,
    SignInMethod? Function()? loading,
    String? Function()? message,
  }) => SignInState(
    phone: phone ?? this.phone,
    showError: showError ?? this.showError,
    loading: loading != null ? loading() : this.loading,
    message: message != null ? message() : this.message,
  );
}

class SignInController extends Notifier<SignInState> {
  @override
  SignInState build() => const SignInState();

  void phoneChanged(String value) =>
      state = state.copyWith(phone: value, showError: false);

  /// Sends the SMS code. Returns the E.164 number on success, else null.
  Future<String?> submitPhone() async {
    if (state.isBusy) return null;
    if (!state.isValid) {
      state = state.copyWith(showError: true);
      return null;
    }
    final number = state.e164;
    return _run(SignInMethod.phone, () async {
      await ref.read(authRepositoryProvider).sendPhoneCode(number);
      return number;
    });
  }

  Future<AuthResult?> social(SocialProvider provider) {
    if (state.isBusy) return Future.value();
    return _run(
      provider == SocialProvider.google
          ? SignInMethod.google
          : SignInMethod.apple,
      () => ref.read(authRepositoryProvider).signInWithSocial(provider),
    );
  }

  Future<T?> _run<T>(SignInMethod m, Future<T> Function() action) async {
    state = state.copyWith(loading: () => m);
    try {
      final r = await action();
      state = state.copyWith(loading: () => null);
      return r;
    } catch (_) {
      state = state.copyWith(
        loading: () => null,
        message: () => AppStrings.genericError,
      );
      return null;
    }
  }

  void clearMessage() => state = state.copyWith(message: () => null);
}

final signInControllerProvider =
    NotifierProvider.autoDispose<SignInController, SignInState>(
      SignInController.new,
    );
