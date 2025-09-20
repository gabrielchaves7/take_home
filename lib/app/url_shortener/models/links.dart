import 'package:equatable/equatable.dart';

final class Links extends Equatable {
  const Links({required this.self, required this.short});

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(self: json['self'] as String, short: json['short'] as String);
  }

  final String self;
  final String short;

  @override
  List<Object> get props => [self, short];
}
