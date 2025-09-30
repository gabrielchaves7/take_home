import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_home/app/design_system/take_home_button.dart';
import 'package:take_home/app/design_system/take_home_icon_button.dart';
import 'package:take_home/app/design_system/take_home_text_field.dart';
import 'package:take_home/app/styles.dart';
import 'package:take_home/app/url_shortener/api_client.dart';
import 'package:take_home/app/url_shortener/repository/url_shortener_repository.dart';
import 'package:take_home/app/url_shortener/url_shortener_export.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_recent_page.dart';
import 'package:take_home/l10n/l10n.dart';

class UrlShortenerPage extends StatelessWidget {
  const UrlShortenerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ApiClient>(
          create: (BuildContext context) => ApiClient(),
        ),
        RepositoryProvider<UrlShortenerRepository>(
          create: (BuildContext context) => UrlShortenerRepository(
            apiClient: context.read(),
          ),
        ),
      ],
      child: BlocProvider(
        create: (__) => UrlShortenerCubit(
          repository: __.read<UrlShortenerRepository>(),
        ),
        child: const UrlShortenerView(),
      ),
    );
  }
}

class UrlShortenerView extends StatefulWidget {
  const UrlShortenerView({super.key});

  @override
  State<UrlShortenerView> createState() => _UrlShortenerViewState();
}

class _UrlShortenerViewState extends State<UrlShortenerView> {
  late TextEditingController textEditingController;

  @override
  void initState() {
    textEditingController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.urlShortenerAppBarTitle)),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          horizontal: TakeHomePadding.pageHorizontalPadding,
        ),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(
                height: TakeHomePadding.pageTopPadding,
              ),
            ),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  Expanded(
                    child: TakeHomeTextField(
                      controller: textEditingController,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Builder(
                      builder: (context) {
                        final status = context.select(
                          (UrlShortenerCubit cubit) => cubit.state.status,
                        );

                        return TakeHomeIconButton(
                          key: const Key('TakeHomeIconButton'),
                          onTap: () {
                            context.read<UrlShortenerCubit>().createAlias(
                              url: textEditingController.text,
                            );
                          },
                          isLoading: status == UrlShortenerStatus.loading,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  l10n.urlShortenerTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const UrlShortenerItems(),
            const UrlShortenerButton(),
          ],
        ),
      ),
    );
  }
}

class UrlShortenerItems extends StatelessWidget {
  const UrlShortenerItems({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.select(
      (UrlShortenerCubit cubit) => cubit.state.items,
    );

    if (items.isNotEmpty) {
      final lastItem = items.first;
      return SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Self: ${lastItem.links.self}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              'Short: ${lastItem.links.short}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return SliverToBoxAdapter(
      child: Text(
        'No items yet',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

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
              builder: (context) => UrlShortenerRecentPage(),
            ),
          );
        },
        label: 'Recently shortened urls',
      ),
    );
  }
}
