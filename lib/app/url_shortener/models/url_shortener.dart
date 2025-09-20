import 'package:equatable/equatable.dart';
import 'package:take_home/app/url_shortener/models/links.dart';

final class UrlShortener extends Equatable {
  const UrlShortener({required this.alias, required this.links});

  factory UrlShortener.fromJson(Map<String, dynamic> json) {
    return UrlShortener(
      alias: json['alias'] as String,
      links: Links.fromJson(json['_links'] as Map<String, dynamic>),
    );
  }

  final String alias;
  final Links links;

  @override
  List<Object> get props => [alias, links];
}
