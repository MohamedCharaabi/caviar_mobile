import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/shimmer_arrows.dart';
import 'package:caviar/presentation/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

const Set<String> defaultIngredients = {
  'chili paste',
  'chili powder',
  'chewy',
  'Red Pepper',
  'Soy Sauce',
  'Sesame Oil',
  'Sesame Seeds',
  'Sugar',
  'Garlic',
  'Ginger',
  'Green Onion',
  'Ground Beef',
  'Pepper Flakes',
  'boiled eggs',
};

class IngredientGrid extends HookWidget {
  const IngredientGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = useState<bool>(true);
    final height = context.height;
    final width = context.width;

    final scrollController = useScrollController();
    final displayArrowIndicator = useState<bool>(true);
    final selectedIngredients = useState<Set<String>>({});
    final ingredients = useState<Set<String>>({});

    void load() {
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
          ingredients.value = defaultIngredients;
          selectedIngredients.value = defaultIngredients;
          isLoading.value = false;
        }
      });
    }

    useEffect(
      () {
        if (isLoading.value) {
          load();
        }

        scrollController.addListener(() {
          if (scrollController.position.pixels > (width * .4)) {
            displayArrowIndicator.value = false;
          } else {
            displayArrowIndicator.value = true;
          }
        });

        return () {
          scrollController.removeListener(() {});
        };
      },
      [scrollController],
    );

    void ingredientClicked(String ingredient) {
      if (selectedIngredients.value.contains(ingredient)) {
        selectedIngredients.value = {...selectedIngredients.value}
          ..remove(ingredient);
      } else {
        selectedIngredients.value = {...selectedIngredients.value}
          ..add(ingredient);
      }
    }

    return SizedBox(
      height: height * .2,
      child: Stack(
        children: [
          GridView.builder(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            padding: const EdgeInsets.only(left: 15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: .8,
            ),
            itemCount: isLoading.value ? 10 : ingredients.value.length,
            itemBuilder: (context, index) {
              if (isLoading.value) {
                return const IngredientShimmer();
              }

              final ingredient = ingredients.value.elementAt(index);
              final isRequired = index < 5;
              final isSelected = selectedIngredients.value.contains(ingredient);

              return IngredientItem(
                isRequired: isRequired,
                ingredient: ingredient,
                isSelected: isSelected,
                onItemClick: () => ingredientClicked(ingredient),
              );
            },
          ),
          if (!isLoading.value && displayArrowIndicator.value)
            const Positioned(
              right: 15,
              bottom: 0,
              top: 0,
              child: ShimmerArrows(
                direction: ArrowDirection.right,
              ),
            ),
        ],
      ),
    );
  }
}

class IngredientItem extends StatelessWidget {
  const IngredientItem({
    required this.isRequired,
    required this.ingredient,
    required this.isSelected,
    required this.onItemClick,
    super.key,
  });

  final bool isRequired;
  final String ingredient;
  final bool isSelected;
  final VoidCallback onItemClick;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 10,
                    left: 10,
                    right: 10,
                  ),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: ShapeDecoration(
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://via.placeholder.com/40x40',
                        ),
                        fit: BoxFit.fill,
                      ),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: context.theme.colorScheme.secondary,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x3F000000),
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!isRequired)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: ClickableAnimation(
                      onTap: onItemClick, // onItemClick(ingredient),
                      borderRadius: BorderRadius.circular(10),
                      child: DecoratedBox(
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          color: !isSelected
                              ? context.theme.colorScheme.secondary
                              : context.theme.colorScheme.primary,
                          shadows: fixedShadow(
                            context.theme.shadowColor,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            isSelected ? Icons.remove : Icons.add,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              ingredient,
              style: context.theme.textTheme.bodyMedium?.copyWith(fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }
}

class IngredientShimmer extends StatelessWidget {
  const IngredientShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: <Widget>[
        ShimmerLoader(
          width: 40,
          height: 40,
        ),
        SizedBox(height: 8),
        ShimmerLoader(
          width: 80,
          height: 15,
        ),
      ],
    );
  }
}
