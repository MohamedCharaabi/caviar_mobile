import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/recrangle_button.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:go_router/go_router.dart';

/// {@template order_details_page}
/// A description for OrderDetailsPage
/// {@endtemplate}
class OrderDetailsPage extends StatelessWidget {
  /// {@macro order_details_page}
  const OrderDetailsPage({super.key});

  /// The static route for OrderDetailsPage
  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const OrderDetailsPage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight + 15,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15, top: 15, bottom: 15),
          child: ClickableAnimation(
            onTap: () => GoRouter.of(context).pop(),
            child: SquareButton(
              width: 33,
              icon: Platform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          context.loc.order_details.toUpperCase(),
          style: context.theme.textTheme.titleMedium?.copyWith(fontSize: 18),
        ),
      ),
      body: const OrderDetailsView(),
    );
  }
}

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                context.loc.order_id.capitalizeFirstOfEach(),
                style: context.theme.textTheme.bodyMedium,
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${context.loc.waiting.capitalizeFirst()}(',
                      style: context.theme.textTheme.bodyMedium,
                    ),
                    TextSpan(
                      text: '3 ${context.loc.orders_ahead}',
                      style: context.theme.textTheme.titleSmall
                          ?.copyWith(color: context.theme.colorScheme.primary),
                    ),
                    TextSpan(
                      text: ')',
                      style: context.theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ).hPadding(15),
          Text(
            '#123334',
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: context.theme.hintColor,
              fontSize: 14,
            ),
          ).hPadding(15),
          const Gutter(),
          Text(
            context.loc.date_time.capitalizeFirstOfEach(),
            style: context.theme.textTheme.bodyMedium,
          ).hPadding(15),
          //  const Gutter(),
          Text(
            '12/02/2023 3:45 PM',
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: context.theme.hintColor,
              fontSize: 14,
            ),
          ).hPadding(15),

          const Gutter(),
          Text(
            context.loc.payment_method.capitalizeFirstOfEach(),
            style: context.theme.textTheme.bodyMedium,
          ).hPadding(15),
          //  const Gutter(),
          Text(
            'Cash',
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: context.theme.hintColor,
              fontSize: 14,
            ),
          ).hPadding(15),

          const Gutter(),
          const Gutter(),

          const Divider().hPadding(width * .15),

          const Gutter(),
          Text(
            context.loc.items.capitalizeFirstOfEach(),
            style: context.theme.textTheme.bodyMedium,
          ).hPadding(15),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: const EdgeInsets.all(15),
            itemCount: 3,
            itemBuilder: (context, index) {
              return OrderItem();
            },
          ),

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
                text: context.loc.cancel.capitalizeFirst(),
              ),
            ),
          ),
          const Gutter(),
        ],
      ),
    );
  }
}

class OrderItem extends StatelessWidget {
  const OrderItem({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return Container(
      width: width,
      padding: const EdgeInsets.all(15),
      margin: EdgeInsets.only(bottom: height * .02),
      decoration: ShapeDecoration(
        color: context.theme.colorScheme.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        shadows: fixedShadow(context.theme.shadowColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: width * 0.2,
            height: width * 0.2,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl:
                    'https://www.koreanbapsang.com/wp-content/uploads/2010/03/DSC3340-2.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Gutter(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Tofu Bowl',
                style: context.theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Gutter(),
              Text(
                '12dt',
                style: context.theme.textTheme.titleSmall,
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: <Widget>[
              const SquareButton(width: 33, icon: Icons.remove),
              const Gutter(),
              Text(
                '1',
                style: context.theme.textTheme.bodyMedium,
              ),
              const Gutter(),
              const SquareButton(width: 33, icon: Icons.add),
            ],
          ),
        ],
      ),
    );
  }
}
