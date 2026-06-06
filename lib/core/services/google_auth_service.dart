import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../constants/app_constants.dart';

final googleAuthServiceProvider = Provider<GoogleAuthService>((ref) {
  return GoogleAuthService();
});

class GoogleAuthService {
  late final GoogleSignIn _googleSignIn;

  GoogleAuthService() {
    _googleSignIn = GoogleSignIn(
      scopes: ['email', 'profile', 'openid'],
      serverClientId: AppConstants.googleServerClientId,
    );
  }

  Future<GoogleSignInAccount?> signIn() async {
    try {
      debugPrint('🔵 GOOGLE AUTH - Starting Sign-In flow');
      
      // Clear previous state to ensure a fresh start on every attempt
      try {
        if (await _googleSignIn.isSignedIn()) {
          debugPrint('🔵 GOOGLE AUTH - Previous session found, signing out for fresh state');
          await _googleSignIn.signOut();
        }
      } catch (e) {
        debugPrint('⚠️ GOOGLE AUTH - Sign-out error (ignoring): $e');
      }

      debugPrint('🔵 GOOGLE AUTH - Calling signIn()...');
      final account = await _googleSignIn.signIn();
      
      if (account == null) {
        debugPrint('🟡 GOOGLE AUTH - User cancelled sign-in picker');
        return null;
      }

      debugPrint('✅ GOOGLE AUTH - Account selected: ${account.email}');
      return account;
    } on PlatformException catch (e) {
      final errorMessage = _mapPlatformException(e);
      debugPrint('❌ GOOGLE AUTH - PlatformException: ${e.code} | Message: ${e.message} | Details: ${e.details}');
      throw Exception(errorMessage);
    } catch (e) {
      debugPrint('❌ GOOGLE AUTH - Generic Exception: $e');
      throw Exception('Google Sign-In failed on this device: $e');
    }
  }

  Future<String?> getIdToken(GoogleSignInAccount account) async {
    try {
      debugPrint('🔑 GOOGLE AUTH - Getting authentication for ${account.email}');
      final auth = await account.authentication;

      final idToken = auth.idToken;
      final accessToken = auth.accessToken;

      // CRITICAL DIAGNOSTIC LOGGING
      debugPrint('📊 GOOGLE AUTH - Token Stats:');
      debugPrint('   - ID Token present: ${idToken != null}');
      if (idToken != null) {
        debugPrint('   - ID Token length: ${idToken.length}');
        debugPrint('   - ID Token sample: ${idToken.substring(0, 20)}...');
      }
      debugPrint('   - Access Token present: ${accessToken != null}');
      if (accessToken != null) {
        debugPrint('   - Access Token length: ${accessToken.length}');
      }

      if (idToken == null || idToken.isEmpty) {
        debugPrint('❌ GOOGLE AUTH - ID Token is missing! This will cause backend verification to fail.');
        // Do not fallback to accessToken here if the backend expects an ID Token
        return null;
      }

      return idToken;
    } catch (e, stackTrace) {
      debugPrint('❌ GOOGLE AUTH - Error fetching tokens: $e');
      debugPrint('❌ GOOGLE AUTH - Stack: $stackTrace');
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      debugPrint('🚪 GOOGLE AUTH - Signed out');
    } catch (e) {
      debugPrint('⚠️ GOOGLE AUTH - Sign-out error: $e');
    }
  }

  String _mapPlatformException(PlatformException e) {
    // Specific handling for common device-specific failures
    if (e.code == '10' || e.message?.contains('DEVELOPER_ERROR') == true) {
      return 'Developer Error (10): This usually means the SHA-1 certificate fingerprint is not registered in the Google Cloud Console for this specific device/build type, or the Web Client ID is incorrect.';
    }
    if (e.code == '7' || e.code == 'network_error') {
      return 'Network Error: Cannot communicate with Google Services. Please check your internet connection.';
    }
    if (e.code == '12500') {
      return 'Sign-In Failed (12500): Often caused by missing or outdated Google Play Services on this device.';
    }
    return 'Google Sign-In Error (${e.code}): ${e.message}';
  }
}
