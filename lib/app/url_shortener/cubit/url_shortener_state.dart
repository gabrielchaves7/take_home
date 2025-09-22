part of 'url_shortener_cubit.dart';

enum UrlShortenerStatus { none, loading, success, failure }

final class UrlShortenerState extends Equatable {
  const UrlShortenerState._({
    this.status = UrlShortenerStatus.none,
    this.items = const <UrlShortener>[],
  });

  const UrlShortenerState.none() : this._(status: UrlShortenerStatus.none);

  UrlShortenerState loading() {
    return UrlShortenerState._(
      status: UrlShortenerStatus.loading,
      items: items,
    );
  }

    UrlShortenerState failure() {
    return UrlShortenerState._(
      status: UrlShortenerStatus.failure,
      items: items,
    );
  }

  UrlShortenerState success(UrlShortener item) {
    return UrlShortenerState._(
      status: UrlShortenerStatus.success,
      items: [...items, item],
    );
  }

  final UrlShortenerStatus status;
  final List<UrlShortener> items;

  @override
  List<Object> get props => [status, items];
}
