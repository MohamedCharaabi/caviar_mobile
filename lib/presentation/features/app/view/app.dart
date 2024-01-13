import 'package:caviar/core/failures/failures_messages.dart';
import 'package:caviar/core/router/router.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/core/theme/dark_theme.dart';
import 'package:caviar/core/theme/light_theme.dart';
import 'package:caviar/l10n/l10n.dart';
import 'package:caviar/presentation/features/app/provider/provider.dart';
import 'package:caviar/presentation/features/app/view/container_transition.dart';
import 'package:caviar/presentation/features/app/view/fade_through_transition.dart';
import 'package:caviar/presentation/features/app/view/fade_transition.dart';
import 'package:caviar/presentation/features/app/view/shared_axis_transition.dart';
import 'package:caviar/presentation/features/tabs/home_tab/widgets/article_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class App extends HookConsumerWidget {
  const App({
    required this.appThemeMode,
    required this.defaultLocale,
    super.key,
  });
  final ThemeMode appThemeMode;
  final Locale defaultLocale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appProviderState = ref.watch(appProvider);

    useEffect(
      () {
        // register FailureMessages in services locator
        GetIt.instance.registerLazySingleton<FailureMessages>(
          () => FailureMessages(context: context),
        );

// update theme mode
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(appProvider.notifier).setThemeMode(appThemeMode);
          ref.read(appProvider.notifier).setLocale(defaultLocale);
        });

        return () {};
      },
      [],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: (appProviderState.themeMode) == ThemeMode.dark
          ? darkTheme
          : lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: appProviderState.defaultLocale,
      routerConfig: router(initialRoute: RouterPaths.home),
      // home: HomePage(),
      // _TransitionsHomePage(),
    );
  }
}

class _TransitionsHomePage extends StatefulWidget {
  @override
  _TransitionsHomePageState createState() => _TransitionsHomePageState();
}

class _TransitionsHomePageState extends State<_TransitionsHomePage> {
  bool _slowAnimations = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material Transitions')),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              children: <Widget>[
                const ArticleItem(
                  index: 1,
                ),
                // _TransitionListTile(
                //   title: 'Container transform',
                //   subtitle: 'OpenContainer',
                //   onTap: () {
                //     Navigator.of(context).push(
                //       MaterialPageRoute<void>(
                //         builder: (BuildContext context) {
                //           return const OpenContainerTransformDemo();
                //         },
                //       ),
                //     );
                //   },
                // ),
                _TransitionListTile(
                  title: 'Shared axis',
                  subtitle: 'SharedAxisTransition',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) {
                          return const SharedAxisTransitionDemo();
                        },
                      ),
                    );
                  },
                ),
                _TransitionListTile(
                  title: 'Fade through',
                  subtitle: 'FadeThroughTransition',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) {
                          return const FadeThroughTransitionDemo();
                        },
                      ),
                    );
                  },
                ),
                _TransitionListTile(
                  title: 'Fade',
                  subtitle: 'FadeScaleTransition',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) {
                          return const FadeScaleTransitionDemo();
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const Divider(height: 0.0),
          SafeArea(
            child: SwitchListTile(
              value: _slowAnimations,
              onChanged: (bool value) async {
                setState(() {
                  _slowAnimations = value;
                });
                // Wait until the Switch is done animating before actually slowing
                // down time.
                if (_slowAnimations) {
                  await Future<void>.delayed(const Duration(milliseconds: 300));
                }
                timeDilation = _slowAnimations ? 20.0 : 1.0;
              },
              title: const Text('Slow animations'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TransitionListTile extends StatelessWidget {
  const _TransitionListTile({
    this.onTap,
    required this.title,
    required this.subtitle,
  });

  final GestureTapCallback? onTap;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15.0,
      ),
      leading: Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(
            color: Colors.black54,
          ),
        ),
        child: const Icon(
          Icons.play_arrow,
          size: 35,
        ),
      ),
      onTap: onTap,
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
