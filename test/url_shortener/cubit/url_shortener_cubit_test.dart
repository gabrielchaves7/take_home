// Ignore for testing purposes
// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:take_home/app/url_shortener/cubit/url_shortener_cubit.dart';
import 'package:take_home/app/url_shortener/models/links.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';

import '../mocks.dart';

void main() {
  group('UrlShortenerCubit', () {
    group('When createAlias is an Ok response', () {
      blocTest(
        'Should emit loading and success states',
        build: () {
          final repository = MockUrlShortenerRepository();

          when(
            () => repository.createAlias(url: any(named: 'url')),
          ).thenAnswer((_) async {
            return UrlShortener(
              alias: 'aliasA',
              links: Links(self: 'selfA', short: 'shortA'),
            );
          });
          return UrlShortenerCubit(repository: repository);
        },
        act: (bloc) => bloc.createAlias(url: 'https://www.google.com'),
        expect: () => [
          UrlShortenerState(status: UrlShortenerStatus.loading),
          UrlShortenerState(
            status: UrlShortenerStatus.success,
            items: const [
              UrlShortener(
                alias: 'aliasA',
                links: Links(self: 'selfA', short: 'shortA'),
              ),
            ],
          ),
        ],
      );
    });

    group('When createAlias is an Error response', () {
      blocTest(
        'Should emit loading and error states',
        build: () {
          final repository = MockUrlShortenerRepository();

          when(
            () => repository.createAlias(url: any(named: 'url')),
          ).thenThrow(Exception());
          return UrlShortenerCubit(repository: repository);
        },
        act: (bloc) => bloc.createAlias(url: 'https://www.google.com'),
        expect: () => [
          UrlShortenerState(status: UrlShortenerStatus.loading),
          UrlShortenerState(
            status: UrlShortenerStatus.failure,
          ),
        ],
      );
    });
  });
}
