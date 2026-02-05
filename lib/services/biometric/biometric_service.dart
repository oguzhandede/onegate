import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// Biometric Service - Handles fingerprint/face authentication
class BiometricService {
  static final LocalAuthentication _auth = LocalAuthentication();
  
  /// Check if device supports biometric authentication
  static Future<bool> isAvailable() async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();
      return canCheck && isSupported;
    } on PlatformException catch (e) {
      debugPrint('❌ Biometric check error: $e');
      return false;
    }
  }
  
  /// Get available biometric types
  static Future<List<BiometricType>> getAvailableTypes() async {
    try {
      return await _auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      debugPrint('❌ Biometric types error: $e');
      return [];
    }
  }
  
  /// Authenticate user with biometric
  static Future<bool> authenticate({
    String reason = 'Uygulamaya erişmek için doğrulayın',
  }) async {
    try {
      final isAvailable = await BiometricService.isAvailable();
      if (!isAvailable) {
        debugPrint('⚠️ Biometric not available');
        return true; // Allow access if biometric not available
      }
      
      final didAuthenticate = await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false, // Allow PIN/Pattern fallback
          useErrorDialogs: true,
        ),
      );
      
      debugPrint(didAuthenticate 
          ? '✅ Biometric authentication successful' 
          : '❌ Biometric authentication failed');
      
      return didAuthenticate;
    } on PlatformException catch (e) {
      debugPrint('❌ Biometric auth error: $e');
      // Return true on error to not block user (graceful degradation)
      return true;
    }
  }
  
  /// Check if fingerprint is enrolled
  static Future<bool> hasFingerprintEnrolled() async {
    final types = await getAvailableTypes();
    return types.contains(BiometricType.fingerprint) ||
           types.contains(BiometricType.strong);
  }
  
  /// Check if face is enrolled
  static Future<bool> hasFaceEnrolled() async {
    final types = await getAvailableTypes();
    return types.contains(BiometricType.face);
  }
}
