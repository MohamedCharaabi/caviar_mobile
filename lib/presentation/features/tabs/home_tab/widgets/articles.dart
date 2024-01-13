import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/features/tabs/home_tab/widgets/article_item.dart';
import 'package:caviar/presentation/features/tabs/home_tab/widgets/article_loading_shimmer.dart';
import 'package:caviar/presentation/widgets/shimmer_arrows.dart';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Articles extends HookWidget {
  const Articles({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    final isLoading = useState<bool>(true);
    final scrollController = useScrollController();
    final displayArrowIndicator = useState<bool>(true);
    void load() {
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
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
          debugPrint('[scrollController] ${scrollController.position.pixels}]');

          if (scrollController.position.pixels > (width * 1.4)) {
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
    return Stack(
      children: [
        SizedBox(
          width: width,
          height: height * .6,
          child: Scrollbar(
            radius: const Radius.circular(5),
            child: GridView.builder(
              controller: scrollController,
              itemCount: 10,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 8,
                childAspectRatio: .9,
              ),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 15, bottom: 5),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return isLoading.value
                    ? const ArticleLoadingShimmer()
                    : ArticleItem(index: index);
              },
            ),
          ),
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
    );
  }
}
