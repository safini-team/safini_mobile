import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/network/auth_token_provider.dart';
import 'package:safini/core/network/dio_network.dart';

class _AnonymousTokens implements AuthTokenProvider {
  @override
  bool get hasSession => false;
  @override
  String? get currentAccessToken => null;
  @override
  Future<String?> getAccessToken() async => null;
  @override
  Future<String?> refreshAfterUnauthorized(String? rejectedAccessToken) async =>
      null;
}

void main() {
  test(
    'a connected but stalled API times out and the next request recovers',
    () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      var requests = 0;
      final subscription = server.listen((request) async {
        if (++requests == 1) {
          return; // TCP works; the API never sends a response.
        }
        request.response.headers.contentType = ContentType.json;
        request.response.write('{"recovered":true}');
        await request.response.close();
      });
      getIt.registerSingleton<AuthTokenProvider>(_AnonymousTokens());
      DioNetwork.initDio();
      final dio = DioNetwork.appAPI;
      dio.options.baseUrl = 'http://127.0.0.1:${server.port}';
      try {
        await expectLater(
          dio.get<dynamic>('/stalled'),
          throwsA(
            isA<DioException>().having(
              (error) => error.type,
              'type',
              DioExceptionType.receiveTimeout,
            ),
          ),
        );
        expect((await dio.get<dynamic>('/retry')).data, {'recovered': true});
      } finally {
        dio.close(force: true);
        await subscription.cancel();
        await server.close(force: true);
        await getIt.reset();
      }
    },
    timeout: const Timeout(Duration(minutes: 1)),
  );
}
