import 'dart:async';

import 'package:take_home/app/url_shortener/api_client.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';
import 'package:take_home/app/url_shortener/result.dart';

class UrlShortenerRepository {
  UrlShortenerRepository({required ApiClient apiClient})
    : _apiClient = apiClient;

  final ApiClient _apiClient;

  Future<UrlShortener> createAlias({required String url}) async {
    final result = await _apiClient.createAlias(url: url);

    switch (result) {
      case Ok<UrlShortener>():
        return result.value;
      case Error<UrlShortener>():
        throw result.error;
    }
  }
}
