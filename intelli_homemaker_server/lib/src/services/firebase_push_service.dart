import 'dart:convert';
import 'dart:io';

import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;
import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Dịch vụ gửi Push Notification qua Firebase Cloud Messaging (FCM HTTP v1 API).
///
/// Hoạt động theo cơ chế best-effort:
/// - Nếu chưa cấu hình Firebase Service Account hoặc user chưa có `fcmToken`,
///   dịch vụ chỉ ghi log và trả về `false` mà không ném ngoại lệ.
/// - Nếu FCM trả về token không hợp lệ (`UNREGISTERED` / `INVALID_ARGUMENT`),
///   dịch vụ tự động xóa `fcmToken` cũ khỏi `AppUser`.
class FirebasePushService {
  static const String _fcmScope =
      'https://www.googleapis.com/auth/firebase.messaging';
  static const String _passwordKey = 'firebaseServiceAccount';
  static const String _envPathKey = 'FIREBASE_SERVICE_ACCOUNT_PATH';
  static const String _envJsonKey = 'FIREBASE_SERVICE_ACCOUNT_JSON';

  final http.Client? httpClient;
  final String? serviceAccountJson;
  final Future<String> Function(Map<String, dynamic> serviceAccountMap)?
  accessTokenProvider;

  FirebasePushService({
    this.httpClient,
    this.serviceAccountJson,
    this.accessTokenProvider,
  });

  /// Gửi push notification tới [targetAppUserId] theo cơ chế best-effort.
  ///
  /// Trả về `true` nếu FCM chấp nhận message, `false` nếu bỏ qua hoặc lỗi.
  Future<bool> sendToUser(
    Session session, {
    required int targetAppUserId,
    required String title,
    required String body,
    Map<String, String>? data,
  }) async {
    try {
      final user = await AppUser.db.findById(session, targetAppUserId);
      final token = user?.fcmToken?.trim();
      if (user == null || token == null || token.isEmpty) {
        session.log(
          '[FCM][best-effort] Bỏ qua gửi tới AppUser($targetAppUserId): chưa có FCM token. '
          'title="$title", body="$body"',
          level: LogLevel.info,
        );
        return false;
      }

      final serviceAccountMap = await _loadServiceAccountMap(session);
      if (serviceAccountMap == null) {
        session.log(
          '[FCM][best-effort] Chưa cấu hình Firebase Service Account. '
          'Giả lập gửi tới AppUser($targetAppUserId): title="$title", body="$body"',
          level: LogLevel.info,
        );
        return false;
      }

      final projectId = serviceAccountMap['project_id']?.toString().trim();
      if (projectId == null || projectId.isEmpty) {
        session.log(
          '[FCM][best-effort] Service Account thiếu project_id.',
          level: LogLevel.warning,
        );
        return false;
      }

      final client = httpClient ?? http.Client();
      final shouldCloseClient = httpClient == null;

      try {
        final accessToken = await _obtainAccessToken(serviceAccountMap, client);
        final uri = Uri.parse(
          'https://fcm.googleapis.com/v1/projects/$projectId/messages:send',
        );

        final payload = <String, dynamic>{
          'message': {
            'token': token,
            'notification': {
              'title': title,
              'body': body,
            },
            if (data != null && data.isNotEmpty) 'data': data,
          },
        };

        final response = await client.post(
          uri,
          headers: {
            'Authorization': 'Bearer $accessToken',
            'Content-Type': 'application/json; charset=utf-8',
          },
          body: jsonEncode(payload),
        );

        if (response.statusCode >= 200 && response.statusCode < 300) {
          session.log(
            '[FCM] Đã gửi thông báo tới AppUser($targetAppUserId).',
            level: LogLevel.info,
          );
          return true;
        }

        session.log(
          '[FCM][best-effort] Gửi thất bại (${response.statusCode}) tới '
          'AppUser($targetAppUserId): ${response.body}',
          level: LogLevel.warning,
        );

        if (_isTokenInvalidResponse(response.statusCode, response.body)) {
          await AppUser.db.updateRow(
            session,
            user.copyWith(fcmToken: null),
            columns: (t) => [t.fcmToken],
          );
          session.log(
            '[FCM] Đã xóa FCM token không hợp lệ của AppUser($targetAppUserId).',
            level: LogLevel.info,
          );
        }

        return false;
      } finally {
        if (shouldCloseClient) {
          client.close();
        }
      }
    } catch (e, stackTrace) {
      session.log(
        '[FCM][best-effort] Lỗi không mong muốn khi gửi tới AppUser($targetAppUserId): $e',
        level: LogLevel.warning,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  Future<String> _obtainAccessToken(
    Map<String, dynamic> serviceAccountMap,
    http.Client client,
  ) async {
    if (accessTokenProvider != null) {
      return accessTokenProvider!(serviceAccountMap);
    }
    final credentials = ServiceAccountCredentials.fromJson(serviceAccountMap);
    final accessCredentials = await obtainAccessCredentialsViaServiceAccount(
      credentials,
      [_fcmScope],
      client,
    );
    return accessCredentials.accessToken.data;
  }

  Future<Map<String, dynamic>?> _loadServiceAccountMap(
    Session session,
  ) async {
    String? rawJson = serviceAccountJson?.trim();
    rawJson ??= session.passwords[_passwordKey]?.trim();
    rawJson ??= Platform.environment[_envJsonKey]?.trim();

    if (rawJson != null && rawJson.isNotEmpty) {
      if (rawJson.startsWith('{')) {
        return jsonDecode(rawJson) as Map<String, dynamic>;
      }
      final file = File(rawJson);
      if (await file.exists()) {
        return jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      }
      return null;
    }

    final envPath = Platform.environment[_envPathKey]?.trim();
    if (envPath != null && envPath.isNotEmpty) {
      final file = File(envPath);
      if (await file.exists()) {
        return jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      }
    }

    return null;
  }

  bool _isTokenInvalidResponse(int statusCode, String body) {
    if (statusCode == 404) return true;
    return body.contains('UNREGISTERED') ||
        body.contains('Requested entity was not found');
  }
}
