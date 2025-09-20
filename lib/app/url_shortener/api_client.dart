import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';
import 'package:take_home/app/url_shortener/result.dart';

class ApiClient {
  ApiClient({Client Function()? clientFactory})
    : _baseUrl = 'url-shortener-server.onrender.com',
      _clientFactory = clientFactory ?? Client.new;

  final String _baseUrl;
  final Client Function() _clientFactory;

  Future<Result<UrlShortener>> createAlias({required String url}) async {
    final client = _clientFactory();
    try {
      final response = await client.post(
        headers: {'Content-Type': 'application/json'},
        Uri.https(_baseUrl, '/api/alias'),
        body: jsonEncode({'url': url}),
      );
      if (response.statusCode == 200) {
        final result = json.decode(response.body) as Map<String, dynamic>;
        return Result.ok(
          UrlShortener.fromJson(result),
        );
      } else {
        return Result.error(
          HttpException('Invalid response: ${response.body}'),
        );
      }
    } on Exception catch (error) {
      return Result.error(error);
    } finally {
      client.close();
    }
  }
}
