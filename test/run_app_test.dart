import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:take_home/l10n/gen/app_localizations.dart';

import 'url_shortener/mocks.dart';

Future<void> mockRunApp(
  Widget widget,
  WidgetTester tester, {
  MockApiClient? apiClient,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: widget,
    ),
  );
}
