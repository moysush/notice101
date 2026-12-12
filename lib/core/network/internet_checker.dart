import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;

/// Checks for a real internet connection with a quick DNS lookup.
///
/// The notices come from a local mock, so without this check turning off
/// Wi-Fi would change nothing. The brief asks for exactly that test.
class InternetChecker {
  const InternetChecker({
    this.host = 'example.com',
    this.timeout = const Duration(seconds: 3),
  });

  final String host;
  final Duration timeout;

  Future<bool> hasConnection() async {
    if (kIsWeb) return true; // dart:io lookups are not available on web.
    try {
      final result = await InternetAddress.lookup(host).timeout(timeout);
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }
}
