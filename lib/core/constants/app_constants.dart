import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;

class AppConstants {
  static const String appName = 'ExpoConnect';
  
  // Choose correct URL based on platform/device
  static String get apiBaseUrl {
    // Production Cloud URL
    const String cloudUrl = 'https://expoconnect-api.onrender.com/api';
    
    if (kIsWeb) {
      // In production web, we use cloudUrl. In local dev, you might change to localhost.
      return cloudUrl;
    } else if (Platform.isAndroid || Platform.isIOS) {
      // Physical devices and Emulators now talk to the Cloud 24/7
      return cloudUrl;
    }
    return cloudUrl;
  }
  
  // Storage Keys
  static const String tokenKey = 'jwt_token';
  static const String userRoleKey = 'user_role';
  
  // Design Constants
  static const double defaultPadding = 20.0;
  static const double defaultBorderRadius = 24.0;
}
