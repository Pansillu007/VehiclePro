import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../constants/app_constants.dart';
import 'auth_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dio(DioRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      // Global timeouts set to 60s to support budget devices and slow backend verification
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      // Important for responsive UI: validate all status codes < 500
      validateStatus: (status) => status != null && status < 500,
    ),
  );

  dio.interceptors.add(ref.watch(authInterceptorProvider));
  
  // Clean logs for production debugging
  dio.interceptors.add(LogInterceptor(
    requestHeader: true,
    requestBody: false, // Set to false to avoid logging sensitive tokens in production
    responseHeader: true,
    responseBody: true,
    error: true,
  ));

  return dio;
}
