import 'package:firebase_auth/firebase_auth.dart';

class EmailPasswordSignInService {
  final FirebaseAuth _auth;
  EmailPasswordSignInService(this._auth);

  Future<User> signInWithEmailAndPassword(String email, String password) async {
    final userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = userCredential.user;
    if (user == null) {
      throw ('User not found');
    } else {
      return user;
    }
  }

  Future<User> signUpWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = userCredential.user;
    if (user == null) {
      print('User creation failed');
      throw ('Failed to create user');
    } else {
      await user.updateProfile(displayName: name);
      await user.reload();
      print('User created: ${user.email}, Name: ${user.displayName}');
      return user;
    }
  }

  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    } else {
      throw ('No user is signed in or email is already verified');
    }
  }

  Future<bool> isVerified() async {
    final user = _auth.currentUser;
    if (user != null) {
      // Reload user data to get the latest verification status
      await user.reload();
      // Get the updated user object
      final updatedUser = _auth.currentUser;
      return updatedUser?.emailVerified ?? false;
    } else {
      throw ('No user is signed in');
    }
  }
}
