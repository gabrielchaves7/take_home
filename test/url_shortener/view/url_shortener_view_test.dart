// Ignore for testing purposes
// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:take_home/app/url_shortener/cubit/url_shortener_cubit.dart';
import 'package:take_home/app/url_shortener/models/links.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_page.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_recent_page.dart';

import '../../helpers/helpers.dart';
import '../mocks.dart';

void main() {
  Widget widget(UrlShortenerCubit cubit) {
    return BlocProvider(
      create: (_) => cubit,
      child: const UrlShortenerView(),
    );
  }

  group('UrlShortenerPage', () {
    testWidgets('Should render Url Shortener Page app bar', (tester) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[]),
        initialState: UrlShortenerState.none(),
      );

      await tester.pumpApp(widget(cubit));
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Take Home'), findsOneWidget);
    });

    testWidgets('Should render Url Shortener Page TextField', (tester) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[]),
        initialState: UrlShortenerState.none(),
      );

      await tester.pumpApp(widget(cubit));
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byKey(Key('TakeHomeIconButton')), findsOneWidget);
    });

    testWidgets('Should render Url Shortener Page Empty State', (tester) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[]),
        initialState: UrlShortenerState.none(),
      );

      await tester.pumpApp(widget(cubit));
      expect(find.text('Last shortened url'), findsOneWidget);
      expect(find.text('No items yet'), findsOneWidget);
    });

    testWidgets('Should display loading', (
      tester,
    ) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[
          UrlShortenerState(
            status: UrlShortenerStatus.loading,
          ),
        ]),
        initialState: UrlShortenerState.none(),
      );

      await tester.pumpApp(widget(cubit));

      expect(find.byType(CircularProgressIndicator), findsNothing);
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('Should display only last card', (
      tester,
    ) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[
          UrlShortenerState(
            items: const [
              UrlShortener(
                alias: 'aliasA',
                links: Links(self: 'selfA', short: 'shortA'),
              ),
              UrlShortener(
                alias: 'aliasB',
                links: Links(self: 'selfB', short: 'shortB'),
              ),
            ],
            status: UrlShortenerStatus.success,
          ),
        ]),
        initialState: UrlShortenerState.none(),
      );

      await tester.pumpApp(widget(cubit));
      await tester.pump();

      expect(find.text('Self: selfB'), findsOneWidget);
      expect(find.text('Short: shortB'), findsOneWidget);
    });

    testWidgets('Should call create alias with right params', (
      tester,
    ) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[
          UrlShortenerState(
            status: UrlShortenerStatus.loading,
          ),
          UrlShortenerState(
            items: const [
              UrlShortener(
                alias: 'aliasA',
                links: Links(self: 'selfA', short: 'shortA'),
              ),
            ],
            status: UrlShortenerStatus.success,
          ),
        ]),
        initialState: UrlShortenerState.none(),
      );
      when(
        () => cubit.createAlias(url: any(named: 'url')),
      ).thenAnswer((_) async {});

      await tester.pumpApp(widget(cubit));
      await tester.enterText(find.byType(TextField), 'https://www.google.com');
      await tester.tap(find.byKey(Key('TakeHomeIconButton')));

      verify(() => cubit.createAlias(url: 'https://www.google.com')).called(1);
    });

    testWidgets('Should display recently urls buttons when list is not empty', (
      tester,
    ) async {
      final cubit = MockUrlShortenerCubit();
      whenListen(
        cubit,
        Stream.fromIterable(<UrlShortenerState>[
          UrlShortenerState(
            items: const [
              UrlShortener(
                alias: 'aliasA',
                links: Links(self: 'selfA', short: 'shortA'),
              ),
            ],
            status: UrlShortenerStatus.success,
          ),
        ]),
        initialState: UrlShortenerState.none(),
      );

      await tester.pumpApp(widget(cubit));
      await tester.pump();

      expect(find.byKey(Key('RecentlyUrlsButton')), findsOneWidget);
    });

    testWidgets(
      'Should open UrlShortenerRecentPage',
      (
        tester,
      ) async {
        final cubit = MockUrlShortenerCubit();
        whenListen(
          cubit,
          Stream.fromIterable(<UrlShortenerState>[
            UrlShortenerState(
              items: const [
                UrlShortener(
                  alias: 'aliasA',
                  links: Links(self: 'selfA', short: 'shortA'),
                ),
              ],
              status: UrlShortenerStatus.success,
            ),
          ]),
          initialState: UrlShortenerState.none(),
        );

        await tester.pumpApp(widget(cubit));
        await tester.pump();

        expect(find.byType(UrlShortenerRecentPage), findsNothing);

        await tester.tap(find.byKey(Key('RecentlyUrlsButton')));
        await tester.pumpAndSettle();

        expect(find.byType(UrlShortenerRecentPage), findsOneWidget);
      },
    );

    testWidgets(
      'Should not open UrlShortenerRecentPage when items is empty',
      (
        tester,
      ) async {
        final cubit = MockUrlShortenerCubit();
        whenListen(
          cubit,
          Stream.fromIterable(<UrlShortenerState>[
            UrlShortenerState(),
          ]),
          initialState: UrlShortenerState.none(),
        );

        await tester.pumpApp(widget(cubit));
        await tester.pump();

        expect(find.byType(UrlShortenerRecentPage), findsNothing);
        await tester.tap(find.byKey(Key('RecentlyUrlsButton')));
        await tester.pumpAndSettle();

        expect(find.byType(UrlShortenerRecentPage), findsNothing);
      },
    );
  });
}
