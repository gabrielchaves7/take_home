part of 'url_shortener_cubit.dart';

enum UrlShortenerStatus { none, loading, success, failure }

final class UrlShortenerState extends Equatable {
  const UrlShortenerState({
    this.status = UrlShortenerStatus.none,
    this.items = const <UrlShortener>[],
  });

  const UrlShortenerState.none() : this(status: UrlShortenerStatus.none);

  UrlShortenerState loading() {
    return UrlShortenerState(
      status: UrlShortenerStatus.loading,
      items: items,
    );
  }

  UrlShortenerState failure() {
    return UrlShortenerState(
      status: UrlShortenerStatus.failure,
      items: items,
    );
  }

  UrlShortenerState success(UrlShortener item) {
    return UrlShortenerState(
      status: UrlShortenerStatus.success,
      items: [...items, item],
    );
  }

  UrlShortener get lastItem => items.last;

  final UrlShortenerStatus status;
  final List<UrlShortener> items;

  @override
  List<Object> get props => [status, items];
}
