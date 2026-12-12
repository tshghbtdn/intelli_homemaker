import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intelli_homemaker_server/src/services/app_user_service.dart';
import 'package:intelli_homemaker_server/src/services/firebase_push_service.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import 'support/auth_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  setUpAll(() {
    AuthServices.set(
      tokenManagerBuilders: [
        JwtConfigFromPasswords(),
      ],
      identityProviderBuilders: [
        ServerpodCloudEmailIdpConfig(
          appDisplayName: 'intelli_homemaker',
        ),
      ],
    );
  });

  withServerpod('Given FCM token & FirebasePushService', (
    sessionBuilder,
    endpoints,
  ) {
    final appUserService = AppUserService();

    test(
      'when calling updateFcmToken without login then throws exception',
      () async {
        await expectLater(
          endpoints.userProfile.updateFcmToken(sessionBuilder, 'token-123'),
          throwsA(isA<Exception>()),
        );
      },
    );

    test(
      'when signed-in user updates and clears fcmToken then persists in AppUser',
      () async {
        final signedIn = await signedInAs(sessionBuilder);
        final session = sessionBuilder.build();

        await endpoints.userProfile.updateFcmToken(
          signedIn.session,
          '  fcm-device-token-abc  ',
        );

        final user = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );
        expect(user.fcmToken, equals('fcm-device-token-abc'));

        await endpoints.userProfile.updateFcmToken(signedIn.session, null);

        final cleared = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );
        expect(cleared.fcmToken, isNull);
      },
    );

    test(
      'when user has no fcmToken then FirebasePushService returns false without error',
      () async {
        final signedIn = await signedInAs(sessionBuilder);
        final session = sessionBuilder.build();
        final user = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );

        final pushService = FirebasePushService();
        final sent = await pushService.sendToUser(
          session,
          targetAppUserId: user.id!,
          title: 'Nhắc việc',
          body: 'Mua sữa tươi',
        );

        expect(sent, isFalse);
      },
    );

    test(
      'when service account is not configured then FirebasePushService falls back to best-effort log',
      () async {
        final signedIn = await signedInAs(sessionBuilder);
        final session = sessionBuilder.build();
        final user = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );
        await appUserService.updateFcmToken(session, user.id!, 'token-xyz');

        final pushService = FirebasePushService();
        final sent = await pushService.sendToUser(
          session,
          targetAppUserId: user.id!,
          title: 'Nhắc việc',
          body: 'Mua sữa tươi',
        );

        expect(sent, isFalse);
      },
    );

    test(
      'when FCM HTTP v1 returns 200 then sendToUser sends valid payload and returns true',
      () async {
        final signedIn = await signedInAs(sessionBuilder);
        final session = sessionBuilder.build();
        final user = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );
        await appUserService.updateFcmToken(session, user.id!, 'fcm-valid-123');

        late Uri capturedUri;
        late Map<String, String> capturedHeaders;
        late Map<String, dynamic> capturedBody;

        final mockClient = MockClient((request) async {
          capturedUri = request.url;
          capturedHeaders = request.headers;
          capturedBody = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response('{"name":"projects/demo-proj/messages/1"}', 200);
        });

        final pushService = FirebasePushService(
          httpClient: mockClient,
          serviceAccountJson: jsonEncode({'project_id': 'demo-proj'}),
          accessTokenProvider: (_) async => 'mock-oauth-token',
        );

        final sent = await pushService.sendToUser(
          session,
          targetAppUserId: user.id!,
          title: 'Hết hạn thực phẩm',
          body: 'Sữa tươi sắp hết hạn',
          data: {'type': 'fridge', 'id': 'abc'},
        );

        expect(sent, isTrue);
        expect(
          capturedUri.toString(),
          equals(
            'https://fcm.googleapis.com/v1/projects/demo-proj/messages:send',
          ),
        );
        expect(
          capturedHeaders['Authorization'],
          equals('Bearer mock-oauth-token'),
        );
        expect(capturedBody['message']['token'], equals('fcm-valid-123'));
        expect(
          capturedBody['message']['notification']['title'],
          equals('Hết hạn thực phẩm'),
        );
        expect(
          capturedBody['message']['notification']['body'],
          equals('Sữa tươi sắp hết hạn'),
        );
        expect(capturedBody['message']['data']['type'], equals('fridge'));
      },
    );

    test(
      'when FCM returns 404 UNREGISTERED then sendToUser clears invalid fcmToken',
      () async {
        final signedIn = await signedInAs(sessionBuilder);
        final session = sessionBuilder.build();
        final user = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );
        await appUserService.updateFcmToken(
          session,
          user.id!,
          'fcm-expired-token',
        );

        final mockClient = MockClient((request) async {
          return http.Response(
            '{"error":{"code":404,"message":"Requested entity was not found.","status":"NOT_FOUND","details":[{"errorCode":"UNREGISTERED"}]}}',
            404,
          );
        });

        final pushService = FirebasePushService(
          httpClient: mockClient,
          serviceAccountJson: jsonEncode({'project_id': 'demo-proj'}),
          accessTokenProvider: (_) async => 'mock-oauth-token',
        );

        final sent = await pushService.sendToUser(
          session,
          targetAppUserId: user.id!,
          title: 'Test',
          body: 'Body',
        );

        expect(sent, isFalse);
        final refreshed = await appUserService.getOrCreateByAuthUserId(
          session,
          signedIn.authUserId,
        );
        expect(refreshed.fcmToken, isNull);
      },
    );
  });
}
