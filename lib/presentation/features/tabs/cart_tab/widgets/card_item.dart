import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CartItem extends HookWidget {
  const CartItem({
    super.key,
    this.isScrollingForward = false,
  });

  final bool isScrollingForward;

  @override
  Widget build(BuildContext context) {
    const defaultRotationRadian = -15.0;
    const defaultRootationAnimationDuration = 1500; // milliseconds
    final defaultPeriodic =
        defaultRootationAnimationDuration / defaultRotationRadian.abs();
    final height = context.height;
    final width = context.width;
    final rotationX = useState<double>(0);

    double radians(double degree) => degree * (3.14 / 180);

    // useEffect(
    //   () {
    //     log('[cart] useEffect ${radians(defaultRotationRadian)}');
    //     log('[cart] useEffect $isScrollingForward');
    //     if (isScrollingForward) {
    //       Timer.periodic(const Duration(milliseconds: 100), (timer) {
    //         log('[cart] current val ${rotationX.value}');
    //         if (rotationX.value <= radians(defaultRotationRadian)) {
    //           timer.cancel();
    //         } else {
    // if(context.mounted) {

    //           rotationX.value = rotationX.value - radians(1);
    // }
    //         }
    //       });
    //     } else {
    //       Timer.periodic(const Duration(milliseconds: 100), (timer) {
    //         log('[cart] current val ${rotationX.value}');
    //         if (rotationX.value >= radians(defaultRotationRadian)) {
    //           timer.cancel();
    //         } else {
    // if(context.mounted){

    //           rotationX.value = rotationX.value + radians(1);
    // }
    //         }
    //       });
    //     }

    //     return () {};
    //   },
    //   [isScrollingForward],
    // );

    return Transform(
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateX(isScrollingForward ? radians(defaultRotationRadian) : 0),
      alignment: Alignment.center,
      child: Container(
        // height: height * 0.15,
        width: width,
        margin: EdgeInsets.only(bottom: height * 0.02),
        padding: const EdgeInsets.all(15),
        decoration: ShapeDecoration(
          color: context.theme.colorScheme.primaryContainer,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                ClickableAnimation(
                  child: SquareButton(
                    width: 33,
                    icon: Icons.delete_outline_rounded,
                    color: context.theme.colorScheme.primary,
                    iconColor: Colors.white,
                  ),
                ),
                const Gutter(),
                Row(
                  children: <Widget>[
                    const ClickableAnimation(
                      child: SquareButton(width: 33, icon: Icons.remove),
                    ),
                    const Gutter(),
                    Text(
                      '1',
                      style: context.theme.textTheme.bodyMedium,
                    ),
                    const Gutter(),
                    const ClickableAnimation(
                      child: SquareButton(width: 33, icon: Icons.add),
                    ),
                  ],
                ),
                const Gutter(),
                ClickableAnimation(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 33,
                      vertical: 8,
                    ),
                    decoration: ShapeDecoration(
                      color: context.theme.colorScheme.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      shadows: fixedShadow(context.theme.shadowColor),
                    ),
                    child: Text(
                      context.loc.customize.capitalizeFirst(),
                      style: context.theme.textTheme.titleSmall
                          ?.copyWith(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
