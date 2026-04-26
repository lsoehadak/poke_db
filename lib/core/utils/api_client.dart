import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://pokeapi.co/api/v2/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        responseType: .json,
        headers: {
          'User-Agent': 'PokeDB_App/1.0',
          'Accept': 'application/json',
        },
      ),
    );

    // _dio.interceptors.add(
    //   LogInterceptor(
    //     // request: true,
    //     // requestBody: true,
    //     // requestHeader: true,
    //     responseBody: true,
    //   ),
    // );
  }

  Dio get instance => _dio;
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final dioProvider = Provider<Dio>((ref) {
  final client = ref.watch(apiClientProvider);
  return client.instance;
});
