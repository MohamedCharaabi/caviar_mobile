import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/domain/usecases/app/update_app_theme_mode_usecase.dart';
import 'package:caviar/presentation/features/app/provider/app_provider.dart';
import 'package:caviar/presentation/features/tabs/home_tab/widgets/articles.dart';
import 'package:caviar/presentation/features/tabs/home_tab/widgets/todays_annonce.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeTabBody extends HookConsumerWidget {
  const HomeTabBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appProviderState = ref.watch(appProvider);
    final width = context.width;
    final searchController = TextEditingController();
    final isSearching = useState(false);
    final searchAnimationController = useAnimationController(
      duration: const Duration(milliseconds: 4000),
    );

    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: kToolbarHeight + context.statusBarHeight),
              // search
              Text(
                'Welcome to Caviar, \nBest Meal Always',
                style: context.theme.textTheme.titleLarge,
              ).hPadding(15),

              const Gutter(),
              Text(
                'Today Annonce',
                style: context.theme.textTheme.titleMedium,
              ).hPadding(15),
              const SizedBox(height: 8),
              const TodaysAnnonces(),
              const SizedBox(height: 20),
              SearchWidget(
                searchController: searchController,
                onTap: () {
                  GoRouter.of(context).push(RouterPaths.search);
                  // isSearching.value = !isSearching.value;
                  // if (isSearching.value) {
                  //   searchAnimationController.forward();
                  // } else {
                  //   searchAnimationController.reverse();
                  // }
                },
              ),

              const SizedBox(height: 20),
              // categories row
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: 15,
                        left: index == 0 ? 15 : 0,
                      ),
                      child: Column(
                        children: [
                          ClickableAnimation(
                            borderRadius: BorderRadius.circular(12),
                            // onTap: () {},
                            child: Container(
                              width: width * .15,
                              height: width * .15,
                              decoration: ShapeDecoration(
                                color: context.theme.colorScheme.secondary,
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(width: 0.50),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                shadows: fixedShadow(context.theme.shadowColor),
                              ),
                              child: Icon(
                                Icons.whatshot,
                                color: Colors.black,
                                size: width * .1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Popular',
                            style: context.theme.textTheme.bodySmall
                                ?.copyWith(fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              const Articles(),
              const SizedBox(height: 20),
            ],
          ),
        ),
        // SizedBox(
        //   height: kToolbarHeight + context.statusBarHeight,
        //   child: AppBar(
        //     backgroundColor: context.theme.scaffoldBackgroundColor,
        //     elevation: 0,
        //     leading: Icon(
        //       Icons.qr_code_scanner,
        //       color: context.theme.colorScheme.onPrimary,
        //     ),
        //     title: ElevatedButton(
        //       onPressed: () async {
        //         final newThemeMode =
        //             appProviderState.themeMode == ThemeMode.light
        //                 ? ThemeMode.dark
        //                 : ThemeMode.light;
        //         // update provider
        //         ref.read(appProvider.notifier).setThemeMode(newThemeMode);
        //         // update db
        //         await GetIt.I<UpdateAppThemeModeUseCase>().call(newThemeMode);
        //       },
        //       child: Text(
        //         appProviderState.themeMode.toString(),
        //         style: const TextStyle(color: Colors.white),
        //       ),
        //     ),
        //     centerTitle: true,
        //     actions: [
        //       InkWell(
        //         onTap: () async {
        //           final status =
        //               await AppTrackingTransparency.trackingAuthorizationStatus;

        //           if (status != TrackingStatus.authorized) {
        //             final newStatus = await AppTrackingTransparency
        //                 .requestTrackingAuthorization();
        //             if (newStatus != TrackingStatus.authorized) {
        //               await Fluttertoast.showToast(
        //                 msg: 'Please allow tracking permission',
        //               );
        //             } else {
        //               await Fluttertoast.showToast(
        //                 msg: 'Tracking permission granted',
        //               );
        //             }
        //           }
        //         },
        //         child: Container(
        //           padding: const EdgeInsets.symmetric(
        //             horizontal: 12,
        //           ),
        //           margin: const EdgeInsets.symmetric(
        //             vertical: kToolbarHeight * 0.2,
        //             horizontal: 15,
        //           ),
        //           decoration: BoxDecoration(
        //             color: context.theme.colorScheme.secondary,
        //             borderRadius: BorderRadius.circular(15),
        //             boxShadow: fixedShadow(context.theme.shadowColor),
        //           ),
        //           child: const Center(
        //             child: Text(
        //               r'$1000.00',
        //               style: TextStyle(
        //                 color: Colors.black,
        //                 fontSize: 12,
        //                 fontFamily: 'Inter',
        //                 fontWeight: FontWeight.w600,
        //               ),
        //             ),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // )
        //     .animate(controller: searchAnimationController, autoPlay: false)
        //     .slide(
        //       begin: const Offset(0, 0),
        //       end: const Offset(0, -1),
        //     )
        //     .fadeOut(
        //       begin: 1,
        //       delay: const Duration(milliseconds: 400),
        //     )
        //     .scaleY(
        //       begin: 1,
        //       end: 0,
        //       delay: const Duration(milliseconds: 500),
        //     ),
      ],
    );
  }
}
