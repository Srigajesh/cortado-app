import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_models.dart';

/// Auth data boundary. Swap [FakeAuthRepository] for an HTTP implementation
/// built on `ApiConfig` when the backend is available.
abstract interface class AuthRepository {
  Future<void> sendPhoneCode(String e164Phone);
  Future<AuthResult> verifyCode(String e164Phone, String code);
  Future<AuthResult> signInWithSocial(SocialProvider provider);
  Future<UserProfile> createAccount(UserProfile profile);
}

/// In-memory stand-in. Any 4-digit code is accepted except `0000`.
/// A number is "new" until an account has been created for it.
class FakeAuthRepository implements AuthRepository {
  final Map<String, UserProfile> _users = {};

  Future<void> _latency() =>
      Future<void>.delayed(const Duration(milliseconds: 700));

  @override
  Future<void> sendPhoneCode(String e164Phone) => _latency();

  @override
  Future<AuthResult> verifyCode(String e164Phone, String code) async {
    await _latency();
    if (code == '0000') throw const InvalidCodeException();
    return AuthResult(identity: e164Phone, profile: _users[e164Phone]);
  }

  @override
  Future<AuthResult> signInWithSocial(SocialProvider provider) async {
    await _latency();
    final id = provider.name;
    return AuthResult(identity: id, profile: _users[id]);
  }

  @override
  Future<UserProfile> createAccount(UserProfile profile) async {
    await _latency();
    _users[profile.identity] = profile;
    return profile;
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FakeAuthRepository(),
);
