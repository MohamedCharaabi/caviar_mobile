import 'dart:async';
import 'dart:developer';

import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/features/tabs/cart_tab/widgets/card_item.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/recrangle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

enum ScrollingDirection { none, reverse, forward }

class CartTabBody extends HookConsumerWidget {
  const CartTabBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final height = context.height;

    final promoCodeCheckIsLoading = useState(false);

    final scrollContoller = useScrollController();
    final scrollingDirection =
        useState<ScrollingDirection>(ScrollingDirection.none);

    Timer? scrollingTimer;
    void updateScroll() {
      scrollingTimer = Timer(const Duration(milliseconds: 300), () {
        if (context.mounted) {
          scrollingDirection.value = ScrollingDirection.none;
        }
      });
    }

    useEffect(
      () {
        scrollContoller.addListener(() {
          if (scrollContoller.position.userScrollDirection ==
              ScrollDirection.reverse) {
            log('[cart] reverse');
            if (scrollingDirection.value != ScrollingDirection.reverse) {
              scrollingDirection.value = ScrollingDirection.reverse;
            }
            scrollingTimer?.cancel();
            updateScroll();
          } else {
            log('[cart] forward');
            if (scrollingDirection.value != ScrollingDirection.reverse) {
              scrollingDirection.value = ScrollingDirection.reverse;
            }
            scrollingTimer?.cancel();
            updateScroll();
          }
        });

        return () {};
      },
      [],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(height: kToolbarHeight),
        Text(
          '${context.loc.items.toUpperCase()} (3):',
          style: context.theme.textTheme.bodyLarge,
        ).hPadding(15),
        const Gutter(),
        Expanded(
          child: SingleChildScrollView(
            controller: scrollContoller,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return CartItem(
                      isScrollingForward: scrollingDirection.value ==
                          ScrollingDirection.reverse,
                    );
                  },
                ),
                const Gutter(),
                Container(
                  height: height * .05,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: ShapeDecoration(
                    color: context.theme.colorScheme.primaryContainer,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 0.50,
                        color: Colors.black.withOpacity(0.800000011920929),
                      ),
                      borderRadius: BorderRadius.circular(55),
                    ),
                    shadows: fixedShadow(context.theme.shadowColor),
                  ),
                  child: TextFormField(
                    style: context.theme.textTheme.bodyMedium,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      hintText: context.loc.enter_promo_code.capitalizeFirst(),
                      hintStyle: context.theme.textTheme.bodyMedium!.copyWith(
                        color: context.theme.hintColor,
                      ),
                      suffixIcon: promoCodeCheckIsLoading.value
                          ? const Align(
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : ClickableAnimation(
                              onTap: () {
                                if (promoCodeCheckIsLoading.value) {
                                  return;
                                }
                                promoCodeCheckIsLoading.value = true;
                                Future.delayed(const Duration(seconds: 2), () {
                                  promoCodeCheckIsLoading.value = false;
                                });
                              },
                              child: const Icon(Icons.arrow_forward),
                            ),
                    ),
                  ),
                ).hPadding(15),
                const Gutter(),
                Text(
                  context.loc.applied_code.capitalizeFirst(),
                  style: context.theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w400),
                ).hPadding(20),
                const Gutter(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'XOJAFNFE',
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: context.theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      '20%',
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: context.theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ).hPadding(20),
                const Gutter(),
                const Gutter(),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: ShapeDecoration(
                    color: context.theme.colorScheme.primaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    shadows: fixedShadow(context.theme.shadowColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        context.loc.bill_details.capitalizeFirst(),
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 18),
                      ),
                      const Gutter(),
                      const Gutter(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            context.loc.sub_total,
                            style: context.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w400),
                          ),
                          Text(
                            '24dt',
                            style: context.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                      const Gutter(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            context.loc.discount.capitalizeFirst(),
                            style: context.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w400),
                          ),
                          Text(
                            '6.0dt',
                            style: context.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                      const Gutter(),
                      const Gutter(),
                      const Divider(),
                      const Gutter(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            context.loc.total.capitalizeFirst(),
                            style: context.theme.textTheme.bodyMedium
                                ?.copyWith(fontSize: 18),
                          ),
                          Text(
                            '18.0dt',
                            style: context.theme.textTheme.bodyMedium
                                ?.copyWith(fontSize: 18),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).hPadding(15),
                const Gutter(),
                Center(
                  child: ClickableAnimation(
                    onTap: () {
                      GoRouter.of(context).push(RouterPaths.qrcodeScan);
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: RectangleButton(
                      width: context.width * .8,
                      text: context.loc.checkout.capitalizeFirst(),
                    ),
                  ),
                ),
                const Gutter(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
