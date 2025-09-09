import 'package:firebase_auth/firebase_auth.dart';

class AuthExceptionHandler {
  static String getErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'No account found with this email address.';
        case 'wrong-password':
          return 'Incorrect password. Please try again.';
        case 'invalid-email':
          return 'Please enter a valid email address.';
        case 'email-already-in-use':
          return 'An account already exists with this email address.';
        case 'weak-password':
          return 'Password should be at least 6 characters long.';
        case 'operation-not-allowed':
          return 'This sign-in method is not enabled.';
        case 'too-many-requests':
          return 'Too many attempts. Please try again later.';
        case 'user-disabled':
          return 'This account has been disabled.';
        case 'network-request-failed':
          return 'Network error. Please check your internet connection.';
        case 'invalid-credential':
          return 'The provided credentials are invalid.';
        case 'account-exists-with-different-credential':
          return 'An account already exists with the same email but different sign-in credentials.';
        case 'credential-already-in-use':
          return 'This credential is already associated with a different user account.';
        default:
          {
            print('error code: ${error.code}');
            return 'Authentication failed. ${error.message ?? 'Please try again.'}';
          }
      }
    }

    // Handle Google Sign-In errors
    if (error.toString().contains('sign_in_canceled')) {
      return 'Sign in was cancelled.';
    }
    if (error.toString().contains('network_error')) {
      return 'Network error. Please check your internet connection.';
    }
    if (error.toString().contains('sign_in_failed')) {
      return 'Google sign in failed. Please try again.';
    }

    // Generic error handling
    return 'Something went wrong. Please try again.';
  }
}
