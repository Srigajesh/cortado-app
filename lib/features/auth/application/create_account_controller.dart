import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/app_strings.dart';
import '../data/auth_repository.dart';
import '../domain/auth_models.dart';

class CreateAccountState {
  const CreateAccountState({
    this.name = '',
    this.gender,
    this.dob,
    this.avatarPath,
    this.showErrors = false,
    this.submitting = false,
    this.message,
  });

  final String name;
  final Gender? gender;
  final DateTime? dob;
  final String? avatarPath;
  final bool showErrors;
  final bool submitting;
  final String? message;

  bool get nameValid => name.trim().length >= 2;
  bool get isValid => nameValid && gender != null && dob != null;
  String? get nameError =>
      showErrors && !nameValid ? AppStrings.nameRequired : null;
  String? get genderError =>
      showErrors && gender == null ? AppStrings.genderRequired : null;
  String? get dobError =>
      showErrors && dob == null ? AppStrings.dobRequired : null;

  CreateAccountState copyWith({
    String? name,
    Gender? gender,
    DateTime? dob,
    String? Function()? avatarPath,
    bool? showErrors,
    bool? submitting,
    String? Function()? message,
  }) => CreateAccountState(
    name: name ?? this.name,
    gender: gender ?? this.gender,
    dob: dob ?? this.dob,
    avatarPath: avatarPath != null ? avatarPath() : this.avatarPath,
    showErrors: showErrors ?? this.showErrors,
    submitting: submitting ?? this.submitting,
    message: message != null ? message() : this.message,
  );
}

class CreateAccountController extends Notifier<CreateAccountState> {
  CreateAccountController(this.identity);
  final String identity;

  @override
  CreateAccountState build() => const CreateAccountState();

  void nameChanged(String v) => state = state.copyWith(name: v);
  void genderChanged(Gender g) => state = state.copyWith(gender: g);
  void dobChanged(DateTime d) => state = state.copyWith(dob: d);
  void removeAvatar() => state = state.copyWith(avatarPath: () => null);
  void clearMessage() => state = state.copyWith(message: () => null);

  Future<void> pickAvatar(ImageSource source) async {
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 800,
        imageQuality: 85,
      );
      if (file != null) state = state.copyWith(avatarPath: () => file.path);
    } catch (_) {
      state = state.copyWith(message: () => AppStrings.photoFailed);
    }
  }

  /// Creates the account; returns the profile on success.
  Future<UserProfile?> submit() async {
    if (state.submitting) return null;
    if (!state.isValid) {
      state = state.copyWith(showErrors: true);
      return null;
    }
    state = state.copyWith(submitting: true);
    try {
      final profile = await ref
          .read(authRepositoryProvider)
          .createAccount(
            UserProfile(
              identity: identity,
              fullName: state.name.trim(),
              gender: state.gender!,
              dateOfBirth: state.dob!,
              avatarPath: state.avatarPath,
            ),
          );
      state = state.copyWith(submitting: false);
      return profile;
    } catch (_) {
      state = state.copyWith(
        submitting: false,
        message: () => AppStrings.genericError,
      );
      return null;
    }
  }
}

final createAccountControllerProvider = NotifierProvider.autoDispose
    .family<CreateAccountController, CreateAccountState, String>(
      CreateAccountController.new,
    );
