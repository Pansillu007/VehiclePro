import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class NetworkRetry {
  static Future<T> execute<T>(
    Future<T> Function() action, {
    int maxAttempts = 3,
    Duration delay = const Duration(seconds: 2),
  }) async {
    int attempts = 0;
    while (true) {
      try {
        attempts++;
        return await action();
      } catch (e) {
        if (attempts >= maxAttempts || !_isRetryable(e)) {
          rethrow;
        }
        debugPrint('⚠️ Network failure (Attempt $attempts/$maxAttempts). Retrying in ${delay.inSeconds}s...');
        await Future.delayed(delay * attempts); // Exponential-ish backoff
      }
    }
  }

  static bool _isRetryable(dynamic e) {
    if (e is DioException) {
      return e.type == DioExceptionType.connectionTimeout ||
             e.type == DioExceptionType.receiveTimeout ||
             e.type == DioExceptionType.sendTimeout ||
             e.type == DioExceptionType.connectionError;
    }
    return false;
  }
}
