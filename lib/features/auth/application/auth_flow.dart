import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_routes.dart';
import '../domain/auth_models.dart';
import 'session_controller.dart';

/// Routes the user after identity is verified: existing users go straight to
/// Home, new users finish their profile first.
void routeAfterAuth(BuildContext context, WidgetRef ref, AuthResult result) {
  final profile = result.profile;
  if (profile != null) {
    ref.read(sessionProvider.notifier).signIn(profile);
    context.go(AppRoutes.home);
  } else {
    context.go(AppRoutes.createAccount, extra: result.identity);
  }
}
