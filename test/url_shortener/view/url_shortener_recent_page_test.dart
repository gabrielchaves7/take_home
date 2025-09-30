// Ignore for testing purposes
// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:take_home/app/url_shortener/models/links.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_recent_page.dart';

import '../../helpers/helpers.dart';

void main() {
  Widget widget(List<UrlShortener> items) {
    return UrlShortenerRecentPage(items: items);
  }

  group('UrlShortenerRecentPage', () {
    testWidgets('Should display app bar', (tester) async {
      await tester.pumpApp(
        widget([]),
      );
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('Should render list of items', (tester) async {
      await tester.pumpApp(
        widget([
          UrlShortener(
            alias: 'aliasA',
            links: Links(self: 'selfA', short: 'shortA'),
          ),
          UrlShortener(
            alias: 'aliasB',
            links: Links(self: 'selfB', short: 'shortB'),
          ),
        ]),
      );
      expect(find.text('Self: selfA'), findsOneWidget);
      expect(find.text('Short: shortA'), findsOneWidget);
      expect(find.text('Self: selfB'), findsOneWidget);
      expect(find.text('Short: shortB'), findsOneWidget);
    });
  });
}
