enum Gender {
  female('Female'),
  male('Male'),
  preferNotToSay('Prefer not to say');

  const Gender(this.label);
  final String label;
}

enum SocialProvider { google, apple }

class UserProfile {
  const UserProfile({
    required this.identity,
    required this.fullName,
    required this.gender,
    required this.dateOfBirth,
    this.avatarPath,
  });

  /// Phone number (E.164) or social provider id the account is keyed by.
  final String identity;
  final String fullName;
  final Gender gender;
  final DateTime dateOfBirth;
  final String? avatarPath;
}

/// Outcome of a successful identity check. [profile] is null for new users,
/// who must still complete account creation.
class AuthResult {
  const AuthResult({required this.identity, this.profile});
  final String identity;
  final UserProfile? profile;
  bool get isNewUser => profile == null;
}

class InvalidCodeException implements Exception {
  const InvalidCodeException();
}
