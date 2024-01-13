import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

const Set<String> cuisines = {
  'All',
  'Korean',
  'Indian',
  'Italian',
  'Chinese',
  'Spanish',
};

class FilterBottomSheet extends HookWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final isSpicy = useState(false);
    final isSweet = useState(false);
    final selectedCuisines = useState<Set<String>>({'All'});

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Gutter(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.loc.filter.capitalizeFirst(),
              style:
                  context.theme.textTheme.titleMedium?.copyWith(fontSize: 20),
            ),
            ClickableAnimation(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 33,
                height: 33,
                decoration: ShapeDecoration(
                  color: context.theme.colorScheme.onBackground,
                  shape: const OvalBorder(),
                  shadows: fixedShadow(context.theme.shadowColor),
                ),
                child: const Icon(Icons.close, color: Colors.black),
              ),
            ),
          ],
        ),
        const Gutter(),
        const Gutter(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.loc.spicy.capitalizeFirst(),
              style: context.theme.textTheme.bodyMedium?.copyWith(fontSize: 20),
            ),
            Switch.adaptive(
              activeColor: context.theme.colorScheme.secondary,
              inactiveTrackColor: context.theme.colorScheme.primary,
              value: isSpicy.value,
              onChanged: (val) {
                isSpicy.value = val;
              },
            ),
          ],
        ),
        const Gutter(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.loc.sweet.capitalizeFirst(),
              style: context.theme.textTheme.bodyMedium?.copyWith(fontSize: 20),
            ),
            Switch.adaptive(
              activeColor: context.theme.colorScheme.secondary,
              inactiveTrackColor: context.theme.colorScheme.primary,
              value: isSweet.value,
              onChanged: (val) {
                isSweet.value = val;
              },
            ),
          ],
        ),
        const Gutter(),
        const Gutter(),
        const Divider(),
        const Gutter(),
        const Gutter(),
        Text(
          context.loc.cuisines.capitalizeFirst(),
          style: context.theme.textTheme.titleMedium?.copyWith(
            fontSize: 20,
            color: const Color(0xFF63615C),
          ),
        ),
        const Gutter(),
        for (final cuisine in cuisines)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                cuisine,
                style:
                    context.theme.textTheme.bodySmall?.copyWith(fontSize: 16),
              ),
              Checkbox.adaptive(
                activeColor: context.theme.colorScheme.secondary,
                value: selectedCuisines.value.contains(cuisine),
                onChanged: (val) {
                  if (val == null) return;
                  if (val) {
                    selectedCuisines.value = {
                      cuisine,
                      ...selectedCuisines.value,
                    };
                  } else {
                    selectedCuisines.value = {...selectedCuisines.value}
                      ..remove(cuisine);
                  }
                },
              ),
            ],
          ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          width: context.width,
          height: context.height * .08,
          child: Row(
            children: <Widget>[
              Flexible(
                flex: 2,
                child: InkWell(
                  onTap: () {},
                  child: Center(
                    child: Text(
                      context.loc.clear_all.capitalizeFirstOfEach(),
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 18,
                        color: const Color(0xFFD62D2E),
                      ),
                    ),
                  ),
                ),
              ),
              const Flexible(
                flex: 4,
                child: ClickableAnimation(child: DefaultButton(text: 'Apply')),
              ),
            ],
          ),
        ),
        const Gutter(),
      ],
    ).hPadding(15);
  }
}
