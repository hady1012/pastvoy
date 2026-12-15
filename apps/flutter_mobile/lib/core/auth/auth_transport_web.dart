import 'dart:convert';
import 'dart:js_interop';

import 'auth_transport.dart';

AuthTransport createPlatformAuthTransport() => _WebAuthTransport();

@JS('fetch')
external JSPromise<_FetchResponse> _fetch(JSString resource, JSAny options);

extension type _FetchResponse._(JSObject _) implements JSObject {
  external int get status;
  external JSPromise<JSString> text();
}

class _WebAuthTransport implements AuthTransport {
  @override
  Future<AuthHttpResponse> postJson(
    Uri uri,
    Map<String, Object?> body, {
    String? bearerToken,
  }) async {
    final headers = <String, Object?>{
      'Content-Type': 'application/json',
      if (bearerToken != null) 'Authorization': 'Bearer $bearerToken',
    };
    final options = <String, Object?>{
      'method': 'POST',
      'headers': headers,
      'body': jsonEncode(body),
      'credentials': 'omit',
      'cache': 'no-store',
    }.jsify()!;
    final response = await _fetch(
      uri.toString().toJS,
      options,
    ).toDart.timeout(const Duration(seconds: 15));
    final text = await response.text().toDart;
    return AuthHttpResponse(response.status, text.toDart);
  }
}
