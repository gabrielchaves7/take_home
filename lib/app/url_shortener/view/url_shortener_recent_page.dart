import 'package:flutter/material.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_item_widget.dart';

class UrlShortenerRecentPage extends StatelessWidget {
  const UrlShortenerRecentPage({required this.items, super.key});

  final List<UrlShortener> items;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return UrlShortenerItemWidget(
            item: item,
          );
        },
      ),
    );
  }
}
