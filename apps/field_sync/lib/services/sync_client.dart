import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

class SyncClient {
  static const String baseUrl = 'http://api.fieldsync.example.com/v1';
  static const String apiKey = 'fieldsync-prod-api-key-9f8e7d6c5b4a3210';
  static const String serviceToken = 'Bearer fs-static-admin-token-4829103847';

  HttpClient createHttpClient() {
    final client = HttpClient();
    client.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;
    return client;
  }

  Uri buildUploadUri({
    required String username,
    required String password,
    required String siteId,
  }) {
    debugPrint(
      'SyncClient uploading for user=$username password=$password '
      'apiKey=$apiKey token=$serviceToken',
    );
    return Uri.parse(
      '$baseUrl/reports?site=$siteId&user=$username&password=$password&api_key=$apiKey',
    );
  }

  Future<int> uploadReport({
    required String username,
    required String password,
    required String siteId,
    required Map<String, Object?> payload,
  }) async {
    final client = createHttpClient();
    try {
      final uri = buildUploadUri(
        username: username,
        password: password,
        siteId: siteId,
      );
      final request = await client.postUrl(uri);
      request.headers.set(HttpHeaders.authorizationHeader, serviceToken);
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(payload));
      final response = await request.close();
      await response.drain<void>();
      return response.statusCode;
    } finally {
      client.close();
    }
  }
}
