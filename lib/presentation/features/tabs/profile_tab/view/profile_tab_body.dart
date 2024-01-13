import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/features/tabs/profile_tab/widgets/orders_tab.dart';
import 'package:caviar/presentation/features/tabs/profile_tab/widgets/reviews_tab.dart';
import 'package:caviar/presentation/features/tabs/profile_tab/widgets/user_infos.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class ProfileTabBody extends HookWidget {
  const ProfileTabBody({super.key});

  final List<Widget> tabs = const [
    OrdersTab(),
    ReviewsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedTab = useState(0);
    final width = context.width;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: kToolbarHeight + context.statusBarHeight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                IconButton(
                    onPressed: () {
                      GoRouter.of(context).push(RouterPaths.settings);
                    },
                    icon: const Icon(Icons.settings)),
              ],
            ),
          ),
          const UserInfos().hPadding(15),
          const SizedBox(height: 20),
          Container(
            decoration: ShapeDecoration(
              color: const Color(0xFFD9D9D9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(55),
              ),
            ),
            padding: const EdgeInsets.all(10),
            child: Stack(
              children: [
                AnimatedAlign(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  alignment: selectedTab.value == 0
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  child: Container(
                    width: (width - 30) / 2 - 10,
                    height: 50,
                    decoration: ShapeDecoration(
                      color: context.theme.colorScheme.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(55),
                      ),
                      shadows: fixedShadow(context.theme.shadowColor),
                    ),
                  ),
                ),
                Row(
                  children: [
                    RoundedButton(
                      text: context.loc.orders,
                      onPressed: () {
                        selectedTab.value = 0;
                      },
                      isSelected: true,
                      selectedColor: context.theme.colorScheme.secondary,
                      unSelectedColor: context.theme.colorScheme.background,
                      width: (width - 30) / 2 - 10,
                    ),
                    RoundedButton(
                      text: context.loc.reviews,
                      onPressed: () {
                        selectedTab.value = 1;
                      },
                      isSelected: true,
                      selectedColor: context.theme.colorScheme.secondary,
                      unSelectedColor: context.theme.colorScheme.background,
                      width: (width - 30) / 2 - 10,
                    ),
                  ],
                ),
              ],
            ),
          ).hPadding(15),
          const Gutter(),
          tabs[selectedTab.value],
        ],
      ),
    );
  }
}

class RoundedButton extends StatelessWidget {
  const RoundedButton({
    required this.text,
    required this.onPressed,
    required this.isSelected,
    required this.selectedColor,
    required this.unSelectedColor,
    required this.width,
    super.key,
  });
  final String text;
  final VoidCallback onPressed;
  final bool isSelected;
  final Color selectedColor;
  final Color unSelectedColor;
  final double width;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: width,
        color: Colors.transparent,
        alignment: Alignment.center,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(55),
            child: Padding(
              padding:
                  EdgeInsets.symmetric(vertical: 15, horizontal: width / 3),
              child: Text(
                text,
                style: context.theme.textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
