import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '#/constants/env.dart';

class RequestTimeoutException implements Exception {}

class NetworkException implements Exception {}

class HttpException implements Exception {
  HttpException(this.status, this.data);

  final int status;
  final Object? data;
}

/// JSON client with a timeout, retries with backoff and typed errors.
/// Author: {{author}}
class HttpClient {
  HttpClient({
    http.Client? client,
    this.baseUrl = apiUrl,
    this.timeout = const Duration(seconds: 15),
    this.retries = 2,
    this.backoff = const Duration(milliseconds: 300),
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;
  final Duration timeout;
  final int retries;
  final Duration backoff;

  Future<Object?> get(String path) => _request('GET', path);
  Future<Object?> post(String path, Object? body) =>
      _request('POST', path, body);
  Future<Object?> put(String path, Object? body) => _request('PUT', path, body);
  Future<Object?> delete(String path) => _request('DELETE', path);

  Future<Object?> _request(String method, String path, [Object? body]) async {
    for (var attempt = 0; ; attempt++) {
      try {
        return await _send(method, path, body);
      } on Exception catch (error) {
        // A repeated POST could create a record twice, and a 4xx fails the same way again.
        final retryable =
            method != 'POST' &&
            (error is! HttpException || error.status >= 500);
        if (!retryable || attempt >= retries) rethrow;
        await Future<void>.delayed(backoff * (1 << attempt));
      }
    }
  }

  Future<Object?> _send(String method, String path, Object? body) async {
    final request = http.Request(method, Uri.parse('$baseUrl$path'));
    request.headers['Content-Type'] = 'application/json';
    if (body != null) request.body = jsonEncode(body);

    final http.Response response;
    try {
      response = await _client
          .send(request)
          .then(http.Response.fromStream)
          .timeout(timeout);
    } on TimeoutException {
      throw RequestTimeoutException();
    } on Exception {
      throw NetworkException();
    }

    final data = _decode(response);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(response.statusCode, data);
    }
    return data;
  }

  // Decodes the bytes as UTF-8, since many APIs leave the charset out of the header.
  Object? _decode(http.Response response) {
    if (response.bodyBytes.isEmpty) return null;
    try {
      return jsonDecode(utf8.decode(response.bodyBytes)) as Object?;
    } on FormatException {
      return null;
    }
  }
}

final httpClient = HttpClient();
