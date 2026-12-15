import 'auth_transport_io.dart'
    if (dart.library.js_interop) 'auth_transport_web.dart'
    as platform;

class AuthHttpResponse {
  const AuthHttpResponse(this.statusCode, this.body);

  final int statusCode;
  final String body;
}

/// Minimal JSON-over-HTTPS client for the sign-in server. Uses dart:io on
/// Android/iOS/desktop and the browser fetch API on the web, so PastVoy needs
/// no extra HTTP dependency.
abstract interface class AuthTransport {
  Future<AuthHttpResponse> postJson(
    Uri uri,
    Map<String, Object?> body, {
    String? bearerToken,
  });

  factory AuthTransport.platform() => platform.createPlatformAuthTransport();
}
