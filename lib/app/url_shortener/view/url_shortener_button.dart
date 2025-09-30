import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_home/app/design_system/take_home_button.dart';
import 'package:take_home/app/url_shortener/url_shortener_export.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_recent_page.dart';

class UrlShortenerButton extends StatelessWidget {
  const UrlShortenerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: TakeHomeButton(
        key: const Key('RecentlyUrlsButton'),
        isDisabled: context
            .select(
              (UrlShortenerCubit cubit) => cubit.state.items,
            )
            .isEmpty,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => UrlShortenerRecentPage(
                items: [],
              ),
            ),
          );
        },
        label: 'Recently shortened urls',
      ),
    );
  }
}
