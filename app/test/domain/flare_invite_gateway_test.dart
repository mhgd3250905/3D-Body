import 'dart:convert';

import 'package:flare/coach/flare_invite_gateway.dart';
import 'package:flare/control/flare_invites.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const url = 'https://invite.example.com';

  test('invite entry supports Android and explicit iOS debug only', () {
    for (final (platform, debug, web, enabled) in [
      (TargetPlatform.android, false, false, true),
      (TargetPlatform.iOS, true, false, true),
      (TargetPlatform.iOS, false, false, false),
      (TargetPlatform.android, true, true, false),
      (TargetPlatform.windows, true, false, false),
    ]) {
      final gateway = FlareInviteGateway.forPlatform(
        platform: platform,
        debug: debug,
        web: web,
        url: url,
      );
      expect(gateway != null, enabled, reason: '$platform, $debug, $web');
      gateway?.close();
    }
    expect(
      FlareInviteGateway.forPlatform(
        platform: TargetPlatform.iOS,
        debug: true,
        web: false,
        url: '',
      ),
      isNull,
    );
  });

  test('legacy Android release defines migrate to the shared gateway', () {
    for (final host in ['https://ugk-ai-gateway.294851575.workers.dev', url]) {
      final gateway = FlareInviteGateway.forPlatform(
        platform: TargetPlatform.android,
        debug: false,
        web: false,
        url: host,
      )!;
      addTearDown(gateway.close);
      expect(
        gateway.endpoint.toString(),
        host == url ? '$url/v1' : 'https://gateway.uuugk.win/v1',
      );
    }
  });

  test('uses Flare anonymous ID and reads verified UTC expiry', () async {
    const userId = r'$RCAnonymousID:0123456789abcdef0123456789abcdef';
    const code = 'abcd-EFGH-jkmn-PQRS';
    final calls = <String>[];
    final gateway = FlareInviteGateway(
      Uri.parse('$url/v1'),
      client: MockClient((request) async {
        calls.add('${request.method} ${request.url.path}');
        expect(request.url.host, 'invite.example.com');
        expect(request.followRedirects, isFalse);
        expect(request.headers['X-App'], 'flare');
        expect(request.headers['Authorization'], 'Bearer rc:$userId');
        if (request.method == 'POST') {
          expect(jsonDecode(request.body), {'code': code});
          return http.Response('{"status":"pending"}', 202);
        }
        expect(request.body, isEmpty);
        return http.Response(
          '{"status":"active","expiresAt":"2026-12-10T12:00:00.000Z"}',
          200,
        );
      }),
    );
    addTearDown(gateway.close);

    expect((await gateway.redeem(userId, code)).result, InviteResult.pending);
    expect(await gateway.status(userId), (
      result: InviteResult.active,
      expiresAt: DateTime.utc(2026, 12, 10, 12),
    ));
    expect(calls, ['POST /v1/invites/redeem', 'GET /v1/invites/status']);
  });

  test(
    'paid access keeps the Worker inactive invite decision separate',
    () async {
      final gateway = FlareInviteGateway(
        Uri.parse('$url/v1'),
        client: MockClient(
          (_) async =>
              http.Response('{"status":"inactive","regularAccess":true}', 200),
        ),
      );
      addTearDown(gateway.close);
      expect(
        (await gateway.status('payer')).result,
        InviteResult.alreadyMember,
      );
    },
  );
}
