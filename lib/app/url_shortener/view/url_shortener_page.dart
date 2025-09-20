import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_home/app/url_shortener/repository/url_shortener_repository.dart';
import 'package:take_home/app/url_shortener/url_shortener_export.dart';
import 'package:take_home/l10n/l10n.dart';

class UrlShortenerPage extends StatelessWidget {
  const UrlShortenerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (__) => UrlShortenerCubit(
        repository: __.read<UrlShortenerRepository>(),
      ),
      child: const UrlShortenerView(),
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
      appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
      body: Row(
        children: [
          SizedBox(
            width: 200,
            child: TextField(
              controller: textEditingController,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<UrlShortenerCubit>().createAlias(
                url: textEditingController.text,
              );
            },
            child: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}

// class UrlShortenerText extends StatelessWidget {
//   const UrlShortenerText({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final count = context.select((CounterCubit cubit) => cubit.state);
//     return Text('$count', style: theme.textTheme.displayLarge);
//   }
// }
