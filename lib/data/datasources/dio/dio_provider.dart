import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/data/datasources/dio/token_interceptor.dart';

import '../api_const.dart';

/// dio di with riverpod
final dioProvider = Provider<Dio>((ref) => DioProvider().init());

class DioProvider {
  Dio dio = Dio();

  /// for proxy-man
  String proxy = Platform.isAndroid ? '<YOUR_LOCAL_IP>:9090' : 'localhost:9090';

  Dio init() {
    if (kDebugMode) {
      // for proxy man log
      // dio.httpClientAdapter = IOHttpClientAdapter(
      //   createHttpClient: () {
      //     // Don't trust any certificate just because their root cert is trusted.
      //     final HttpClient client = HttpClient(
      //       context: SecurityContext(withTrustedRoots: true),
      //     );
      //     // You can test the intermediate / root cert here. We just ignore it.
      //     client.findProxy = (url) {
      //       return 'PROXY $proxy';
      //     };
      //     client.badCertificateCallback =
      //         ((X509Certificate cert, String host, int port) => true);
      //
      //     return client;
      //   },
      // );
    }

    dio.options = BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 60),
      headers: {"Accept": "application/json"},
      baseUrl: ApiConst.baseUrl,
    );
    dio.interceptors.add(TokenInterceptor());

    return dio;
  }
}
