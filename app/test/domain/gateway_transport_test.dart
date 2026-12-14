import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flare/coach/flare_invite_gateway.dart';
import 'package:flare/coach/gateway_io.dart';
import 'package:flare/coach/membership_gateway.dart';
import 'package:flare/control/flare_invites.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'default gateway uses the domestic domain and isolates custom endpoints',
    () {
      expect(MembershipGateway.baseUrl, 'https://gateway.uuugk.win/v1');
      expect(
        MembershipGateway.fallbackFor(MembershipGateway.baseUrl),
        'https://ugk-ai-gateway.294851575.workers.dev/v1',
      );
      expect(MembershipGateway.fallbackFor('https://test.invalid/v1'), isNull);
      expect(MembershipGateway.normalizeBaseUrl('http://test.invalid'), isNull);
    },
  );

  Future<HttpServer> bind() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    return server;
  }

  Uri base(HttpServer server) =>
      Uri.parse('http://127.0.0.1:${server.port}/v1');

  test(
    'connection refused switches invite POST, status and coach once',
    () async {
      final backup = await bind();
      final primary = await bind();
      final url = base(primary);
      await primary.close(force: true);
      final calls = <String>[];
      backup.listen((request) async {
        expect(request.headers.value('authorization'), 'Bearer rc:user');
        expect(request.headers.value('x-app'), 'flare');
        final body = await utf8.decoder.bind(request).join();
        calls.add('${request.method} ${request.uri} $body');
        request.response.write(
          '{"status":"active","expiresAt":"2030-01-01T00:00:00Z"}',
        );
        await request.response.close();
      });
      final invites = FlareInviteGateway(
        url,
        client: gatewayClient(url, base(backup)),
      );
      addTearDown(invites.close);
      expect((await invites.redeem('user', 'abc')).result, InviteResult.active);
      expect((await invites.status('user')).result, InviteResult.active);
      final chat = MembershipGateway(
        readUserId: () => 'user',
        onNotice: (_) {},
        client: gatewayClient(url, base(backup)),
      );
      addTearDown(chat.close);
      expect(
        (await chat.post(
          Uri.parse('$url/chat/completions?x=1'),
          body: 'hi',
        )).statusCode,
        200,
      );
      expect(calls, [
        'POST /v1/invites/redeem {"code":"abc"}',
        'GET /v1/invites/status ',
        'POST /v1/chat/completions?x=1 hi',
      ]);
    },
  );

  test('TLS handshake failure uses the alternate origin', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);
    server.listen((socket) async {
      socket.write('HTTP/1.1 400 Bad Request\r\nConnection: close\r\n\r\n');
      await socket.close();
      socket.destroy();
    });
    final backup = await bind();
    var calls = 0;
    backup.listen((request) async {
      await request.drain<void>();
      calls++;
      request.response.write('{"status":"inactive"}');
      await request.response.close();
    });
    final primary = Uri.parse('https://127.0.0.1:${server.port}/v1');
    final gateway = FlareInviteGateway(
      primary,
      client: gatewayClient(primary, base(backup)),
    );
    addTearDown(gateway.close);
    expect((await gateway.status('user')).result, InviteResult.inactive);
    expect(calls, 1);
  });

  for (final failure in ['reset', 'timeout', '503', 'redirect']) {
    test('never replay a sent redemption on $failure', () async {
      final backup = await bind();
      final primary = await bind();
      var sent = 0;
      var retried = 0;
      backup.listen((r) {
        retried++;
        r.response.close();
      });
      final received = Completer<void>();
      final release = Completer<void>();
      primary.listen((r) async {
        await r.drain<void>();
        sent++;
        if (!received.isCompleted) received.complete();
        if (failure == 'reset') {
          (await r.response.detachSocket(writeHeaders: false)).destroy();
          return;
        }
        if (failure == 'timeout') await release.future;
        if (failure == 'redirect') {
          await r.response.redirect(base(backup), status: 307);
          return;
        }
        r.response.statusCode = 503;
        r.response.write('{}');
        await r.response.close();
      });
      final url = base(primary);
      final invites = FlareInviteGateway(
        url,
        client: gatewayClient(url, base(backup)),
        timeout: const Duration(seconds: 1),
      );
      addTearDown(invites.close);
      final result = invites.redeem('user', 'abc');
      await received.future;
      expect((await result).result, InviteResult.unavailable);
      if (failure == 'timeout') release.complete();
      expect(sent, 1);
      expect(retried, 0);
    });
  }
}
