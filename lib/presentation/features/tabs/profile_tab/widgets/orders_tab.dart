import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          context.loc.upcoming,
          style: context.theme.textTheme.bodyMedium
              ?.copyWith(fontFamily: StringConstants.robotoCondenced),
        ).hPadding(15),
        ListView.builder(
          itemCount: 1,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          itemBuilder: (context, index) {
            return Container(
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                shadows: fixedShadow(context.theme.shadowColor),
              ),
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.only(bottom: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '3 items',
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 14, color: Colors.black),
                      ),
                      Text(
                        '#12354',
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 14, color: Colors.black),
                      ),
                    ],
                  ),
                  const Gutter(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.loc.now.capitalizeFirst(),
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 14, color: Colors.black),
                      ),
                      Text(
                        '12 min',
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 14, color: Colors.black),
                      ),
                    ],
                  ),
                  const Gutter(),
                  Text(
                    'Waiting(3 orders ahead)',
                    style: context.theme.textTheme.bodyMedium
                        ?.copyWith(fontSize: 14, color: Colors.black),
                  ),
                  const Gutter(),
                  SizedBox(
                    height: width * 0.1,
                    child: Row(
                      children: [
                        Flexible(
                          flex: 3,
                          child: ClickableAnimation(
                            onTap: () {},
                            child: Container(
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                shadows: fixedShadow(context.theme.shadowColor),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                context.loc.cancel,
                                style: context.theme.textTheme.bodyMedium
                                    ?.copyWith(
                                  fontSize: 14,
                                  fontFamily: StringConstants.robotoCondenced,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Gutter(),
                        Flexible(
                          flex: 4,
                          child: ClickableAnimation(
                            onTap: () {},
                            child: Container(
                              decoration: ShapeDecoration(
                                color: context.theme.colorScheme.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                shadows: fixedShadow(context.theme.shadowColor),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                context.loc.track_order.capitalizeFirstOfEach(),
                                style: context.theme.textTheme.bodyMedium
                                    ?.copyWith(
                                  fontSize: 14,
                                  fontFamily: StringConstants.robotoCondenced,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const Gutter(),
        Text(
          context.loc.latest_orders.capitalizeFirstOfEach(),
          style: context.theme.textTheme.bodyMedium
              ?.copyWith(fontFamily: StringConstants.robotoCondenced),
        ).hPadding(15),
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          itemBuilder: (context, index) {
            return Container(
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                shadows: fixedShadow(context.theme.shadowColor),
              ),
              margin: EdgeInsets.only(bottom: index == 3 ? 0 : 15),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '3 items',
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 14, color: Colors.black),
                      ),
                      Text(
                        '#12354',
                        style: context.theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 14, color: Colors.black),
                      ),
                    ],
                  ),
                  const Gutter(),
                  Text(
                    'Today 12:30 PM',
                    style: context.theme.textTheme.bodyMedium
                        ?.copyWith(fontSize: 14, color: Colors.black),
                  ),
                  const Gutter(),
                  Text(
                    context.loc.order_paid.capitalizeFirst(),
                    style: context.theme.textTheme.bodyMedium
                        ?.copyWith(fontSize: 14, color: Colors.black),
                  ),
                  const Gutter(),
                  SizedBox(
                    height: width * 0.1,
                    child: Row(
                      children: [
                        Flexible(
                          flex: 3,
                          child: ClickableAnimation(
                            onTap: () {},
                            child: Container(
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                shadows: fixedShadow(context.theme.shadowColor),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                context.loc.rate.capitalizeFirst(),
                                style: context.theme.textTheme.bodyMedium
                                    ?.copyWith(
                                  fontSize: 14,
                                  fontFamily: StringConstants.robotoCondenced,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Gutter(),
                        Flexible(
                          flex: 4,
                          child: ClickableAnimation(
                            onTap: () {},
                            child: Container(
                              decoration: ShapeDecoration(
                                color: context.theme.colorScheme.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                shadows: fixedShadow(context.theme.shadowColor),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                context.loc.details.capitalizeFirst(),
                                style: context.theme.textTheme.bodyMedium
                                    ?.copyWith(
                                  fontSize: 14,
                                  fontFamily: StringConstants.robotoCondenced,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
