import 'dart:io';

import 'package:http/http.dart' as http;

http.Client gatewayClient(Uri? primary, Uri? fallback) =>
    primary == null || fallback == null || primary.origin == fallback.origin
    ? http.Client()
    : _GatewayClient(primary, fallback);

class _GatewayClient extends http.BaseClient {
  _GatewayClient(this.primary, this.fallback);

  final Uri primary;
  final Uri fallback;
  final _io = HttpClient()..connectionTimeout = const Duration(seconds: 6);

  Future<HttpClientRequest> _connect(http.BaseRequest request) async {
    final url = request.url;
    try {
      return await _io.openUrl(request.method, url);
    } on SocketException {
      if (url.origin != primary.origin) rethrow;
    } on TlsException {
      if (url.origin != primary.origin) rethrow;
    }
    return _io.openUrl(
      request.method,
      url.replace(
        scheme: fallback.scheme,
        host: fallback.host,
        port: fallback.port,
      ),
    );
  }

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    // Only opening a socket can switch origins. Once the request starts,
    // even a reset before response headers may mean a completed redemption.
    final outgoing = await _connect(request);
    outgoing.followRedirects = false;
    outgoing.contentLength = request.contentLength ?? -1;
    request.headers.forEach(outgoing.headers.set);
    await outgoing.addStream(request.finalize());
    final response = await outgoing.close();
    final headers = <String, String>{};
    response.headers.forEach((key, values) => headers[key] = values.join(','));
    return http.StreamedResponse(
      response,
      response.statusCode,
      request: request,
      headers: headers,
      contentLength: response.contentLength < 0 ? null : response.contentLength,
      reasonPhrase: response.reasonPhrase,
      persistentConnection: response.persistentConnection,
      isRedirect: response.isRedirect,
    );
  }

  @override
  void close() => _io.close(force: true);
}
