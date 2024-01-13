import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/features/article/widgets/ingredients_grid.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class DetailsTab extends HookWidget {
  const DetailsTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Gutter(),
        Text(
          'Description:',
          style: context.theme.textTheme.titleMedium,
        ).hPadding(15),
        const SizedBox(
          height: 8,
        ),
        Text(
          '''Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia, molestiae quas vel sint commodi repudiandae consequuntur voluptatum laborum''',
          style: context.theme.textTheme.bodySmall?.copyWith(fontSize: 14),
          textAlign: TextAlign.justify,
        ).hPadding(15),
        const Gutter(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${context.loc.ingredients.capitalizeFirst()}:',
              style: context.theme.textTheme.titleMedium,
            ),
            ClickableAnimation(
              borderRadius: BorderRadius.circular(12),
              child: DecoratedBox(
                decoration: ShapeDecoration(
                  color: context.theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  shadows: fixedShadow(context.theme.shadowColor),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 4,
                  ),
                  child: Text(
                    context.loc.reset.capitalizeFirst(),
                    style: context.theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ).hPadding(15),
        const SizedBox(
          height: 8,
        ),
        const IngredientGrid(),
        const SizedBox(
          height: 20,
        ),
        const Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Container(
              width: 136,
              height: 54,
              decoration: ShapeDecoration(
                color: context.theme.colorScheme.onSecondaryContainer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  SquareButton(
                    width: width * .1,
                    icon: Icons.remove,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      '2',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: StringConstants.roboto,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SquareButton(
                    width: width * .1,
                    icon: Icons.add,
                  ),
                ],
              ),
            ),
            Container(
              width: width * .5,
              height: 54,
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              decoration: ShapeDecoration(
                color: context.theme.colorScheme.secondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                shadows: fixedShadow(context.theme.shadowColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'Add to Cart',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: StringConstants.roboto,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '12dt',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: StringConstants.roboto,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ).hPadding(15),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
