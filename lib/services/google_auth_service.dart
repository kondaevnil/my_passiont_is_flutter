import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GoogleAuthService {
  static Future<UserCredential> signInWithGoogle() async {
    try {
      // Create a new provider
      GoogleAuthProvider googleProvider = GoogleAuthProvider();

      // Add scopes if needed (optional)
      googleProvider.addScope('https://www.googleapis.com/auth/userinfo.email');
      googleProvider.addScope('https://www.googleapis.com/auth/userinfo.profile');

      // For web, use signInWithPopup
      if (kIsWeb) {
        return await FirebaseAuth.instance.signInWithPopup(googleProvider);
      } else {
        // For mobile platforms, we would typically use the google_sign_in package
        // But since we're focusing on web for now, we'll throw an error
        throw UnsupportedError('Google Sign-In is only supported on web platform in this implementation');
      }
    } catch (e) {
      // Log error for debugging
      debugPrint('Error signing in with Google: $e');
      rethrow;
    }
  }

  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}