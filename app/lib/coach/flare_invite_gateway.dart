import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../control/flare_invites.dart';
import 'membership_gateway.dart';

class FlareInviteGateway implements MembershipInvites {
  FlareInviteGateway(
    this._baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 25),
  }) : _client = client ?? MembershipGateway.transport(_baseUrl.toString());

  final Duration timeout;
  final Uri _baseUrl;
  final http.Client _client;

  @visibleForTesting
  Uri get endpoint => _baseUrl;

  static FlareInviteGateway? forPlatform({
    required TargetPlatform platform,
    required bool debug,
    required bool web,
    String url = const String.fromEnvironment('FLARE_INVITE_GATEWAY_URL'),
  }) {
    if (web ||
        (platform != TargetPlatform.android &&
            !(platform == TargetPlatform.iOS && debug))) {
      return null;
    }
    // Older stable builds explicitly supplied the workers.dev origin.
    // Keep isolated debug deployments separate from the production pair.
    final legacy = MembershipGateway.normalizeBaseUrl(url);
    final normalized =
        platform == TargetPlatform.android &&
            (url.isEmpty || legacy == MembershipGateway.legacyProduction)
        ? MembershipGateway.baseUrl
        : legacy;
    return normalized == null
        ? null
        : FlareInviteGateway(Uri.parse(normalized));
  }

  @override
  Future<InviteReply> redeem(String appUserId, String code) =>
      _request('redeem', appUserId, code: code);

  @override
  Future<InviteReply> status(String appUserId) => _request('status', appUserId);

  Future<InviteReply> _request(
    String operation,
    String appUserId, {
    String? code,
  }) async {
    try {
      final request =
          http.Request(
              code == null ? 'GET' : 'POST',
              _baseUrl.replace(path: '${_baseUrl.path}/invites/$operation'),
            )
            ..followRedirects = false
            ..headers['X-App'] = 'flare'
            ..headers['Authorization'] = 'Bearer rc:$appUserId';
      if (code != null) {
        request.headers['Content-Type'] = 'application/json';
        request.body = jsonEncode({'code': code});
      }
      final response = await _send(request).timeout(timeout);
      return _parse(response.statusCode, jsonDecode(response.body));
    } on Exception {
      return (result: InviteResult.unavailable, expiresAt: null);
    }
  }

  Future<http.Response> _send(http.Request request) async =>
      http.Response.fromStream(await _client.send(request));

  InviteReply _parse(int status, Object? payload) {
    if ((status, payload) case (
      200,
      {'status': 'active', 'expiresAt': final String end},
    )) {
      final expiresAt = DateTime.tryParse(end);
      if (expiresAt != null && expiresAt.isUtc) {
        return (result: InviteResult.active, expiresAt: expiresAt);
      }
    }
    final result = switch ((status, payload)) {
      (200, {'status': 'inactive', 'regularAccess': true}) =>
        InviteResult.alreadyMember,
      (200, {'status': 'inactive'}) => InviteResult.inactive,
      (202, {'status': 'pending'}) => InviteResult.pending,
      (429, _) => InviteResult.rateLimited,
      (>= 400 && < 500, {'error': 'invalid_code' || 'code_unavailable'}) =>
        InviteResult.invalid,
      (>= 400 && < 500, {'error': 'already_member'}) =>
        InviteResult.alreadyMember,
      (>= 400 && < 500, {'error': 'already_redeemed'}) =>
        InviteResult.alreadyRedeemed,
      (>= 400 && < 500, {'error': 'active_invite'}) =>
        InviteResult.activeInvite,
      _ => InviteResult.unavailable,
    };
    return (result: result, expiresAt: null);
  }

  @override
  void close() => _client.close();
}
