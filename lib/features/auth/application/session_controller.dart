import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_models.dart';

/// Holds the signed-in user (null = signed out). Router guards listen to this.
class SessionController extends Notifier<UserProfile?> {
  @override
  UserProfile? build() => null;

  void signIn(UserProfile profile) => state = profile;
  void signOut() => state = null;
}

final sessionProvider = NotifierProvider<SessionController, UserProfile?>(
  SessionController.new,
);
