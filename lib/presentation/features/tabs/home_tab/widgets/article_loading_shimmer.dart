import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:shimmer/shimmer.dart';

class ArticleLoadingShimmer extends StatelessWidget {
  const ArticleLoadingShimmer({super.key});
  @override
  Widget build(BuildContext context) {
    const defaultHorizontalPadding = 10.0;
    final height = context.height;
    return Container(
      decoration: ShapeDecoration(
        color: context.theme.colorScheme.primaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: height * .1,
              width: context.width,
              decoration: const BoxDecoration(
                color: Color(0xFFD9D9D9),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
            ),
            const Gutter(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  color: const Color(0xFFD9D9D9),
                  height: 15,
                  width: 30,
                ),
                Container(
                  color: const Color(0xFFD9D9D9),
                  height: 15,
                  width: 30,
                ),
              ],
            ).hPadding(defaultHorizontalPadding),
            const Gutter(),
            Container(
              height: 15,
              color: const Color(0xFFD9D9D9),
            ).hPadding(defaultHorizontalPadding),
            Container(
              height: 15,
              width: 50,
              color: const Color(0xFFD9D9D9),
            ).hPadding(defaultHorizontalPadding),
            const Gutter(),
            Container(
              color: const Color(0xFFD9D9D9),
              height: 15,
              width: 20,
            ).hPadding(defaultHorizontalPadding),
          ],
        ),
      ),
    );
  }
}
