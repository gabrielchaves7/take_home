import 'package:flutter/material.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';


class UrlShortenerItemWidget extends StatelessWidget {
  const UrlShortenerItemWidget({required this.item, super.key});

  final UrlShortener item;
  @override
  Widget build(BuildContext context) {
    return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Self: ${item.links.self}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              'Short: ${item.links.short}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        );
  }

}