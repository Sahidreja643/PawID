
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_profile.dart';
import 'user_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserService _userService = UserService();

  User? get currentUser => _auth.currentUser;

  Future<UserCredential> register({
    required UserProfile profile,
    required String password,
  }) async {
    final credential =
        await _auth.createUserWithEmailAndPassword(
      email: profile.email.trim(),
      password: password,
    );

    try {
      await _userService.createUser(profile);

      await credential.user?.updateDisplayName(
        profile.fullName,
      );

      return credential;
    } catch (error) {
      try {
        await credential.user?.delete();
      } catch (_) {
        // Keep the original registration error.
      }

      rethrow;
    }
  }

  Future<UserCredential> login({
    required String username,
    required String password,
  }) async {
    final profile =
        await _userService.getUserByUsername(username);

    if (profile == null || profile.email.trim().isEmpty) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'Username not found.',
      );
    }

    return _auth.signInWithEmailAndPassword(
      email: profile.email.trim(),
      password: password,
    );
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
