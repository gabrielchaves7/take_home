import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:take_home/app/url_shortener/api_client.dart';
import 'package:take_home/app/url_shortener/cubit/url_shortener_cubit.dart';

class MockApiClient extends Mock implements ApiClient {}

class MockUrlShortenerCubit extends MockCubit<UrlShortenerState>
    implements UrlShortenerCubit {}
