import 'dart:convert';
import 'dart:io';

import 'auth_transport.dart';

AuthTransport createPlatformAuthTransport() => _IoAuthTransport();

class _IoAuthTransport implements AuthTransport {
  @override
  Future<AuthHttpResponse> postJson(
    Uri uri,
    Map<String, Object?> body, {
    String? bearerToken,
  }) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.cacheControlHeader, 'no-store');
      if (bearerToken != null) {
        request.headers.set(
          HttpHeaders.authorizationHeader,
          'Bearer $bearerToken',
        );
      }
      request.write(jsonEncode(body));
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      final text = await response
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 15));
      return AuthHttpResponse(response.statusCode, text);
    } finally {
      client.close(force: true);
    }
  }
}
