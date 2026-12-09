abstract interface class AuthRepository {
  bool get isSignedIn;

  /// Emits the current sign-in state first, then every change.
  Stream<bool> watchSignedIn();
}
