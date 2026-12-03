import '#/core/http_client.dart';

/// An error whose message is safe to show a user.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Turns any thrown value into a message that is safe to show a user.
/// Author: {{author}}
AppException sanitizeError(Object error, String fallback) => switch (error) {
  AppException() => error,
  RequestTimeoutException() => const AppException(
    'The request took too long. Please try again.',
  ),
  NetworkException() => const AppException(
    'Unable to reach the server. Please try again later.',
  ),
  HttpException(status: < 500, data: {'message': final String message}) =>
    AppException(message),
  _ => AppException(fallback),
};

Future<T> withErrorHandling<T>(
  Future<T> Function() fetch,
  String fallback,
) async {
  try {
    return await fetch();
  } catch (error, stackTrace) {
    Error.throwWithStackTrace(sanitizeError(error, fallback), stackTrace);
  }
}
