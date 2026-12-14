import 'dart:convert';

import 'package:http/http.dart' as http;

import 'gateway_web.dart' if (dart.library.io) 'gateway_io.dart';

enum GatewayRejection { premiumRequired, dailyQuota, rateLimit }

typedef GatewayNotice = ({GatewayRejection kind, int? limit});

/// Host transport for the SDK's normal OpenAI-compatible client.
class MembershipGateway extends http.BaseClient {
  MembershipGateway({
    required this.readUserId,
    required this.onNotice,
    http.Client? client,
  }) : _client = client ?? transport(baseUrl);

  static const _production = 'https://gateway.uuugk.win';
  static const legacyProduction =
      'https://ugk-ai-gateway.294851575.workers.dev/v1';
  static const _legacyAi = String.fromEnvironment('FLARE_AI_GATEWAY_URL');
  static const _primary = String.fromEnvironment('FLARE_GATEWAY_PRIMARY_URL');

  static String? get baseUrl {
    if (const bool.hasEnvironment('FLARE_GATEWAY_PRIMARY_URL')) {
      return normalizeBaseUrl(_primary);
    }
    final legacy = normalizeBaseUrl(_legacyAi);
    return _legacyAi.isEmpty || legacy == legacyProduction
        ? '$_production/v1'
        : legacy;
  }

  static String? fallbackFor(String? primary) {
    if (primary == null || primary != baseUrl) return null;
    const override = String.fromEnvironment('FLARE_GATEWAY_FALLBACK_URL');
    if (const bool.hasEnvironment('FLARE_GATEWAY_FALLBACK_URL')) {
      return normalizeBaseUrl(override);
    }
    // Never send test codes or IDs to production from a custom deployment.
    return primary == '$_production/v1' ? legacyProduction : null;
  }

  static http.Client transport(String? primary) {
    final backup = fallbackFor(primary);
    return gatewayClient(
      primary == null ? null : Uri.parse(primary),
      backup == null ? null : Uri.parse(backup),
    );
  }

  final String? Function() readUserId;
  final void Function(GatewayNotice) onNotice;
  final http.Client _client;

  static String? normalizeBaseUrl(String configuredUrl) {
    final uri = Uri.tryParse(configuredUrl.trim());
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        !const ['', '/', '/v1', '/v1/'].contains(uri.path)) {
      return null;
    }
    return uri.replace(path: '/v1').toString();
  }

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final appUserId = readUserId();
    if (appUserId == null) {
      onNotice((kind: GatewayRejection.premiumRequired, limit: null));
      return http.StreamedResponse(
        Stream.value(utf8.encode('{"error":"not_premium"}')),
        402,
        headers: {'content-type': 'application/json'},
        request: request,
      );
    }
    request.headers
      ..['X-App'] = 'flare'
      ..['Authorization'] = 'Bearer rc:$appUserId';
    request.followRedirects = false;
    final response = await _client.send(request);
    if (response.statusCode == 402) {
      onNotice((kind: GatewayRejection.premiumRequired, limit: null));
      return response;
    }
    if (response.statusCode != 429) return response;
    final bytes = await response.stream.toBytes();
    try {
      final json = jsonDecode(utf8.decode(bytes));
      if (json case {
        'error': 'quota_exceeded',
        'limit': final int limit,
      } when limit > 0) {
        onNotice((kind: GatewayRejection.dailyQuota, limit: limit));
      } else if (json case {'error': 'rate_limited'}) {
        onNotice((kind: GatewayRejection.rateLimit, limit: null));
      }
    } on FormatException {
      // Let the SDK handle an unexpected proxy response as a standard 429.
    }
    return http.StreamedResponse(
      Stream.value(bytes),
      response.statusCode,
      headers: response.headers,
      contentLength: bytes.length,
      request: response.request,
      reasonPhrase: response.reasonPhrase,
    );
  }

  @override
  void close() {
    _client.close();
    super.close();
  }
}
