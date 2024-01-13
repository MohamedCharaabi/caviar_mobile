import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/features/article/widgets/article_body.dart';
import 'package:caviar/presentation/features/article/widgets/details_tab.dart';
import 'package:caviar/presentation/features/tabs/profile_tab/widgets/reviews_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';

class ArticlePage extends StatelessWidget {
  const ArticlePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ArticleBody(),
    );
  }
}

class CustomArticle extends StatelessWidget {
  const CustomArticle({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 250.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                title: const Text(
                  "Collapsing Toolbar",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
                background: Image.network(
                  // "https://i.pinimg.com/564x/15/68/74/15687422736584f42e9e4962594c7a2c.jpg",
                  'https://www.onegreenplanet.org/wp-content/uploads/2017/03/32147797332_058cdaefdb.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverAppBarDelegate(
                const TabBar(
                  labelColor: Colors.black87,
                  indicatorColor: Colors.deepOrange,
                  unselectedLabelColor: Colors.grey,
                  tabs: [
                    Tab(
                      text: "Tab 1",
                    ),
                    Tab(text: "Tab 2"),
                  ],
                ),
              ),
              pinned: true,
            ),
          ];
        },
        body: Container(
          padding: const EdgeInsets.all(10.0),
          child: const TabBarView(
            children: <Widget>[
              DetailsTab(),
              ReviewsTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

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
    return Container(
      color: Colors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}

class BackgroundSliver extends StatelessWidget {
  const BackgroundSliver({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }
}

class _FlexibleSpaceBar extends StatelessWidget {
  const _FlexibleSpaceBar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    return SliverAppBar(
      expandedHeight: height * .3,
      flexibleSpace: const FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        stretchModes: [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            BackgroundSliver(),
            Positioned(child: Icon(Icons.arrow_back), top: 20, left: 20),
          ],
        ),
      ),
    );
  }
}

const _maxHeaderExtent = 100.0;

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final percent = shrinkOffset / _maxHeaderExtent;
    return Stack(
      children: <Widget>[
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: _maxHeaderExtent,
            color: Colors.blue,
            child: Column(
              children: <Widget>[
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: <Widget>[
                    AnimatedOpacity(
                      opacity: percent > .1 ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(Icons.arrow_back),
                    ),
                    Text(
                      'KIMICHI',
                      style: context.theme.textTheme.titleLarge,
                    ),
                  ],
                ),
                const Gutter(),
                Row(
                  children: <Widget>[
                    const Icon(Icons.favorite),
                    Text(
                      '124',
                      style: context.theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  double get maxExtent => _maxHeaderExtent;

  @override
  double get minExtent => _maxHeaderExtent;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class HeaderTitle extends SliverPersistentHeaderDelegate {
  HeaderTitle({required this.title});

  final String title;
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      alignment: Alignment.center,
      child: Text(
        title,
        style: context.theme.textTheme.bodyMedium,
      ),
    );
  }

  @override
  double get maxExtent => _maxHeaderExtent;

  @override
  double get minExtent => _maxHeaderExtent;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
