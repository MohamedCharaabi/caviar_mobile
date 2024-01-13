import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/features/search/widgets/category_ship.dart';
import 'package:caviar/presentation/features/search/widgets/fitler_bottom_sheet.dart';
import 'package:caviar/presentation/features/search/widgets/search_result_item.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/search_widget.dart';
import 'package:caviar/presentation/widgets/shimmer_loader.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

final List<String> categories = [
  'All',
  'Korean',
  'Japanese',
  'Chinese',
  'Western',
  'Fast Food',
  'Dessert',
  'Drink',
];

class SearchBody extends HookWidget {
  /// {@macro search_body}
  const SearchBody({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = useTextEditingController();
    final searchInputFocus = useFocusNode();
    final seletectedCategory = useState<Set<String>>({"All"});

    final isLoading = useState(true);

    void load() {
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
          isLoading.value = false;
        }
      });
    }

    void filterButtonClick() {
      showBottomSheet(
        context: context,
        builder: (context) => const FilterBottomSheet(),
        backgroundColor: context.theme.colorScheme.background,
      );
    }

    useEffect(
      () {
        load();
        return () {};
      },
      [],
    );

    return Column(
      children: <Widget>[
        const Gutter(),
        Row(
          children: <Widget>[
            InkWell(
              onTap: () {
                GoRouter.of(context).pop();
              },
              child: const Icon(Icons.arrow_back_ios),
            ),
            Expanded(
              child: Container(
                height: 42,
                padding: const EdgeInsets.only(left: 15),
                child: TextFormField(
                  focusNode: searchInputFocus,
                  controller: searchController,
                  cursorColor: context.theme.colorScheme.secondary,
                  style: context.theme.textTheme.titleSmall,
                  decoration: InputDecoration(
                    hintText: context.loc.search_here.capitalizeFirst(),
                    hintStyle: context.theme.textTheme.bodyMedium!.copyWith(
                      color: context.theme.hintColor,
                    ),
                    // suffix: suffixWidget,
                    suffixIcon: ClickableAnimation(
                      onTap: searchController.clear,
                      borderRadius: BorderRadius.circular(50),
                      child: const Icon(
                        Icons.cancel_outlined,
                      ),
                    ),
                    suffixIconConstraints: const BoxConstraints(
                      minWidth: 2,
                      minHeight: 2,
                    ),
                    contentPadding: const EdgeInsets.only(
                      top: 4,
                      bottom: 4,
                      left: 12,
                      right: 24,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(55),
                      borderSide: BorderSide(
                        color: context.theme.colorScheme.onPrimary,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(55),
                      borderSide: BorderSide(
                        color: context.theme.colorScheme.secondary,
                      ),
                    ),
                    fillColor: context.theme.colorScheme.background,
                    filled: true,
                  ),
                ),
              ),
            ),
          ],
        ).hPadding(15),
        const Gutter(),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: ClickableAnimation(
                  borderRadius: BorderRadius.circular(12),
                  onTap: filterButtonClick,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: context.theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: fixedShadow(context.theme.shadowColor),
                      border: Border.all(
                        color: context.theme.colorScheme.onPrimary,
                        width: 0.50,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.tune_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          context.loc.filter.capitalizeFirst(),
                          style: context.theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              for (final cat in categories)
                CategorieShip(
                  isSelected: seletectedCategory.value.contains(cat),
                  cat: cat,
                  onTap: () {
                    if (seletectedCategory.value.contains(cat)) {
                      seletectedCategory.value = {
                        ...seletectedCategory.value,
                      }..remove(cat);
                    } else {
                      seletectedCategory.value = {
                        ...seletectedCategory.value,
                        cat,
                      };
                    }
                  },
                ),
            ],
          ),
        ),
        const Gutter(),
        Expanded(
          child: Scrollbar(
            radius: const Radius.circular(15),
            child: isLoading.value
                ? Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: 5,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return const Padding(
                          padding: EdgeInsets.only(bottom: 15),
                          child: SearchLoadingItem(),
                        );
                      },
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    itemBuilder: (context, index) {
                      return const Padding(
                        padding: EdgeInsets.only(bottom: 15),
                        child: SearchResultItem(),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class SearchLoadingItem extends StatelessWidget {
  const SearchLoadingItem({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final imageWidth = width * 0.25;
    return Row(
      children: [
        Container(
          height: imageWidth,
          width: imageWidth,
          decoration: BoxDecoration(
            color: const Color(0xFFD9D9D9),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const Gutter(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              width: width - imageWidth - 60,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShimmerLoader(
                    width: 100,
                  ),
                  ShimmerLoader(),
                ],
              ),
            ),
            const SizedBox(height: 5),
            const ShimmerLoader(),
            const Gutter(),
            const ShimmerLoader(
              width: 150,
            ),
          ],
        ),
      ],
    );
  }
}
