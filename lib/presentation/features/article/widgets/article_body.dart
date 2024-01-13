import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/features/article/provider/provider.dart';
import 'package:caviar/presentation/features/article/widgets/details_tab.dart';
import 'package:caviar/presentation/features/article/widgets/reviews_tab.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:drop_shadow/drop_shadow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ArticleBody extends HookConsumerWidget {
  const ArticleBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final height = context.height;
    final width = context.width;

    final titleOpacity = useState<double>(0);
    final hideInfos = useState<bool>(false);

    final scrollController = useScrollController();
    useEffect(
      () {
        scrollController.addListener(() {
          log('scrollController.offset ${scrollController.offset} / ${height * 0.2}');
          if (scrollController.offset >= height * 0.3) {
            log('close title');
            if (hideInfos.value == false) {
              hideInfos.value = true;
            }
          } else {
            log('open title');
            if (hideInfos.value) {
              hideInfos.value = false;
            }
          }
        });
        return () {};
      },
      [],
    );

    return DefaultTabController(
      length: 2,
      child: NestedScrollView(
        controller: scrollController,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          log('innerBoxIsScrolled $innerBoxIsScrolled');

          return <Widget>[
            SliverAppBar(
              expandedHeight:
                  titleOpacity.value > .5 ? height * 0.4 : height * 0.6,
              floating: true,
              pinned: true,
              automaticallyImplyLeading: false,
              collapsedHeight: kToolbarHeight + 15,
              title: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: titleOpacity.value,
                child: Text(
                  'Korean Tofu',
                  style: context.theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ).hPadding(15),
              ),
              actions: [
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: titleOpacity.value,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '12',
                          style: context.theme.textTheme.bodyLarge,
                        ),
                        TextSpan(
                          text: 'dt',
                          style: context.theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ).hPadding(15),
              ],
              leading: Padding(
                padding: const EdgeInsets.only(top: 8, left: 8),
                child: SquareButton(
                  width: width * .1,
                  icon:
                      Platform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back,
                  onPressed: () {
                    GoRouter.of(context).pop();
                  },
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: SizedBox(
                  height: height * 0.4,
                  child: Stack(
                    children: [
                      DropShadow(
                        spread: 0,
                        blurRadius: 8,
                        offset: const Offset(0, 6),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SizedBox(
                            height: height * 0.4,
                            width: width,
                            child: ClipPath(
                              clipper: ImageClipper(),
                              child: Hero(
                                tag: 'article_1',
                                child: CachedNetworkImage(
                                  imageUrl:

                                      // 'https://futuredish.com/wp-content/uploads/2021/04/Tofu-Jjageuli-7-6.jpg',
                                      // 'https://upload.wikimedia.org/wikipedia/commons/3/3a/Spring_onion_pancake_2013.JPG',
                                      // 'https://photos.smugmug.com/Food/Bread-Bakers/i-6c9XDxB/0/L/IMG_6356-L.jpg',
                                      'https://www.onegreenplanet.org/wp-content/uploads/2017/03/32147797332_058cdaefdb.jpg',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: kToolbarHeight,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Column(
                                children: <Widget>[
                                  ClickableAnimation(
                                    child: SquareButton(
                                      width: width * .13,
                                      icon: Icons.favorite,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  ClickableAnimation(
                                    child: SquareButton(
                                      width: width * .13,
                                      icon: Icons.share,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                centerTitle: false,
                titlePadding: EdgeInsets.zero,
                title: hideInfos.value || titleOpacity.value > .5
                    ? null
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          SizedBox(
                            height: height * .4,
                          ),
                          Text(
                            'Korean Tofu',
                            style: context.theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ).hPadding(15),
                          // const SizedBox(
                          //   height: 8,
                          // ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: <Widget>[
                                  Icon(
                                    Icons.favorite_rounded,
                                    color: context.theme.colorScheme.onPrimary,
                                    size: 20,
                                  ),
                                  Text(
                                    ' 23 Likes',
                                    style: context.theme.textTheme.bodySmall
                                        ?.copyWith(
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '12',
                                      style: context.theme.textTheme.bodyLarge,
                                    ),
                                    TextSpan(
                                      text: 'dt',
                                      style: context.theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ).hPadding(15),
                          // const Gutter(),
                          DecoratedBox(
                            decoration: ShapeDecoration(
                              color: context.theme.colorScheme.secondary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              // shadows: fixedShadow(context.theme.shadowColor),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 5,
                                horizontal: 20,
                              ),
                              child: Text(
                                context.loc.available.capitalizeFirst(),
                                style: context.theme.textTheme.bodyMedium
                                    ?.copyWith(
                                  color: Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ).hPadding(15),
                          const Gutter(),
                        ],
                      ),
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverAppBarDelegate(
                TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: context.theme.colorScheme.primary,
                  indicatorWeight: 3,
                  dividerColor: Colors.transparent,
                  indicatorPadding: const EdgeInsets.symmetric(horizontal: 15),
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(
                      width: 3,
                      color: context.theme.colorScheme.primary,
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  tabs: [
                    Text(
                      context.loc.details.capitalizeFirst(),
                      style: context.theme.textTheme.bodyMedium,
                    ).vPadding(14),
                    Text(
                      context.loc.reviews.capitalizeFirst(),
                      style: context.theme.textTheme.bodyMedium,
                    ).vPadding(14),
                  ],
                ),
                scrollerPercentageChanged: (percent) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (context.mounted && percent >= 0.5) {
                      titleOpacity.value = percent;
                    } else {
                      titleOpacity.value = 0.0;
                    }
                  });
                },
              ),
              pinned: true,
            ),
          ];
        },
        body: SizedBox(
          height: height * .4,
          child: const TabBarView(
            children: [DetailsTab(), ReviewsTab()],
          ),
        ),
      ),
    );
  }
}

class ImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, size.height * 0.82)
      ..cubicTo(
        0,
        size.height * 0.82,
        size.width * 0.2430025,
        size.height * 0.9769452,
        size.width * 0.5101781,
        size.height * 0.9769452,
      )
      ..cubicTo(
        size.width * 0.7773537,
        size.height * 0.9769452,
        size.width,
        size.height * 0.82,
        size.width,
        size.height * 0.82,
      )
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(
    this._tabBar, {
    required this.scrollerPercentageChanged,
  });
  final TabBar _tabBar;

  final ValueChanged<double> scrollerPercentageChanged;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final percent = shrinkOffset / maxExtent;
    log('[article] percent $percent');

    scrollerPercentageChanged(percent);

    return Align(
      child: ColoredBox(
        color: context.theme.scaffoldBackgroundColor,
        child: _tabBar,
      ),
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
