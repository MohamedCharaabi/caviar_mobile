import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/features/home/widgets/bottom_nav_item.dart';
import 'package:caviar/presentation/features/tabs/cart_tab/view/cart_tab_body.dart';
import 'package:caviar/presentation/features/tabs/favorites_tab/view/favorites_tab_body.dart';
import 'package:caviar/presentation/features/tabs/home_tab/view/home_tab_body.dart';
import 'package:caviar/presentation/features/tabs/profile_tab/view/profile_tab_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// {@template home_page}
/// A description for HomePage
/// {@endtemplate}
class HomePage extends HookWidget {
  /// {@macro home_page}
  const HomePage({super.key});

  /// The static route for HomePage
  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const HomePage());
  }

  static const tabs = [
    HomeTabBody(),
    FavoritesTabBody(),
    CartTabBody(),
    ProfileTabBody(),
  ];
  @override
  Widget build(BuildContext context) {
    final currentTabIndex = useState(0);

    // timeDilation = 10.0;
    return Scaffold(
      body: tabs[currentTabIndex.value],
      bottomNavigationBar: Container(
        width: context.width,
        height: kBottomNavigationBarHeight,
        decoration: BoxDecoration(
          color: context.theme.scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BottomNavItem(
              icon: Icons.home,
              isSelected: currentTabIndex.value == 0,
              onTab: () {
                currentTabIndex.value = 0;
              },
            ),
            BottomNavItem(
              icon: Icons.favorite,
              isSelected: currentTabIndex.value == 1,
              onTab: () {
                currentTabIndex.value = 1;
              },
            ),
            Badge(
              backgroundColor: context.theme.colorScheme.primary,
              largeSize: 20,
              label: Text(
                '30',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontFamily: StringConstants.roboto,
                  fontWeight: FontWeight.w400,
                ),
              ),
              child: BottomNavItem(
                icon: Icons.shopping_cart_sharp,
                isSelected: currentTabIndex.value == 2,
                onTab: () {
                  currentTabIndex.value = 2;
                },
              ),
            ),
            BottomNavItem(
              icon: Icons.person_2,
              isSelected: currentTabIndex.value == 3,
              onTab: () {
                currentTabIndex.value = 3;
              },
            ),
          ],
        ),
      ),
    );
  }
}
