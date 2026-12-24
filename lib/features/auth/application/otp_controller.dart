import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_strings.dart';
import '../data/auth_repository.dart';
import '../domain/auth_models.dart';

const int otpLength = 4;
const int otpResendSeconds = 30;

class OtpState {
  const OtpState({
    this.code = '',
    this.secondsLeft = otpResendSeconds,
    this.verifying = false,
    this.resending = false,
    this.error,
  });

  final String code;
  final int secondsLeft;
  final bool verifying;
  final bool resending;
  final String? error;

  bool get isComplete => code.length == otpLength;
  bool get canResend => secondsLeft == 0 && !resending && !verifying;

  OtpState copyWith({
    String? code,
    int? secondsLeft,
    bool? verifying,
    bool? resending,
    String? Function()? error,
  }) => OtpState(
    code: code ?? this.code,
    secondsLeft: secondsLeft ?? this.secondsLeft,
    verifying: verifying ?? this.verifying,
    resending: resending ?? this.resending,
    error: error != null ? error() : this.error,
  );
}

class OtpController extends Notifier<OtpState> {
  OtpController(this.phone);
  final String phone;
  Timer? _timer;

  @override
  OtpState build() {
    ref.onDispose(() => _timer?.cancel());
    _startTimer();
    return const OtpState();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (state.secondsLeft <= 1) {
        t.cancel();
        state = state.copyWith(secondsLeft: 0);
      } else {
        state = state.copyWith(secondsLeft: state.secondsLeft - 1);
      }
    });
  }

  void codeChanged(String value) =>
      state = state.copyWith(code: value, error: () => null);

  /// Returns the auth result, or null if verification failed (error is set).
  Future<AuthResult?> verify() async {
    if (!state.isComplete || state.verifying) return null;
    state = state.copyWith(verifying: true, error: () => null);
    try {
      final r = await ref
          .read(authRepositoryProvider)
          .verifyCode(phone, state.code);
      state = state.copyWith(verifying: false);
      return r;
    } on InvalidCodeException {
      state = state.copyWith(
        verifying: false,
        code: '',
        error: () => AppStrings.otpInvalid,
      );
    } catch (_) {
      state = state.copyWith(
        verifying: false,
        error: () => AppStrings.genericError,
      );
    }
    return null;
  }

  /// Returns true when a new code was requested.
  Future<bool> resend() async {
    if (!state.canResend) return false;
    state = state.copyWith(resending: true, error: () => null);
    try {
      await ref.read(authRepositoryProvider).sendPhoneCode(phone);
      state = state.copyWith(
        resending: false,
        secondsLeft: otpResendSeconds,
        code: '',
      );
      _startTimer();
      return true;
    } catch (_) {
      state = state.copyWith(
        resending: false,
        error: () => AppStrings.genericError,
      );
      return false;
    }
  }
}

final otpControllerProvider = NotifierProvider.autoDispose
    .family<OtpController, OtpState, String>(OtpController.new);
