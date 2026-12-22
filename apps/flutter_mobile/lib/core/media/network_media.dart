import 'dart:io';

import 'package:flutter/services.dart';

/// Settings for media loaded from the network (destination photos).
abstract final class NetworkMedia {
  /// Photos are skipped under `flutter test`, so widget tests stay offline and
  /// show the bundled illustrated artwork instead.
  static bool enabled = !Platform.environment.containsKey('FLUTTER_TEST');

  /// Wikimedia asks API and media clients to identify themselves.
  static const headers = {
    'User-Agent': 'PastVoy/1.0 (Flutter course project; https://github.com/hady1012/pastvoy)',
  };
}

/// Opens an https link in the app that handles it (YouTube for 360° videos).
abstract final class ExternalLinkLauncher {
  /// Handled by MainActivity on Android.
  static const channel = MethodChannel('pastvoy/external_links');

  /// Returns false when no app could open [uri] or the platform has no
  /// handler, so callers can show the link instead.
  static Future<bool> open(Uri uri) async {
    if (uri.scheme != 'https') return false;
    try {
      final opened = await channel.invokeMethod<bool>('openUrl', {
        'url': uri.toString(),
      });
      return opened ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Opens the phone's share sheet with [text]. Returns false when sharing
  /// is not available.
  static Future<bool> share(String text) async {
    try {
      final shared = await channel.invokeMethod<bool>('share', {'text': text});
      return shared ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
