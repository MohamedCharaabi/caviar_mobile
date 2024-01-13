import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/features/app/view/container_transition.dart';
import 'package:caviar/presentation/features/article/article.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class ArticleItem extends HookWidget {
  const ArticleItem({required this.index, super.key});
  final int index;

  @override
  Widget build(BuildContext context) {
    const defaultHorizontalPadding = 10.0;
    final isLiked = useState<bool>(false);
    final height = context.height;

    void showMarkedAsDoneSnackbar(bool? isMarkedAsDone) {
      if (isMarkedAsDone ?? false) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Marked as done!'),
        ));
      }
    }

    return ClickableAnimation(
      onTap: () {
        GoRouter.of(context).push(RouterPaths.article);
      },
      child: Container(
        decoration: ShapeDecoration(
          color: context.theme.colorScheme.primaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          shadows: fixedShadow(context.theme.shadowColor),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: defaultHorizontalPadding),
              child: Column(
                children: [
                  SizedBox(
                    height: height * .1,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: Hero(
                        tag: 'article_$index',
                        child: CachedNetworkImage(
                          imageUrl:
                              // 'https://futuredish.com/wp-content/uploads/2018/01/Tteokbokki-1.jpg',
                              'https://www.onegreenplanet.org/wp-content/uploads/2017/03/32147797332_058cdaefdb.jpg',
                          height: 87,
                          width: context.width,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              color: const Color(0xFFD9D9D9),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gutter(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tteokbokki',
                        style: context.theme.textTheme.bodyMedium,
                        // ?.copyWith(color: Colors.black),
                      ),
                      Text(
                        '12 dt',
                        style: context.theme.textTheme.bodySmall?.copyWith(
                          // color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ).hPadding(defaultHorizontalPadding),
                  const Gutter(),
                  Text(
                    'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia...',
                    style: context.theme.textTheme.bodySmall?.copyWith(
                        // color: Colors.black,
                        ),
                  ).hPadding(defaultHorizontalPadding),
                  const Gutter(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '124 ${context.loc.likes.capitalizeFirst()}',
                        style: context.theme.textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF63615C),
                          fontSize: 14,
                        ),
                      ),
                      Container(
                        width: 116,
                        height: 39,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFD9D9D9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ClickableAnimation(
                              child:
                                  SquareButton(width: 24, icon: Icons.remove),
                            ),
                            Text(
                              '1',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w500,
                                height: 0,
                              ),
                            ),
                            ClickableAnimation(
                              child: SquareButton(width: 24, icon: Icons.add),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).hPadding(defaultHorizontalPadding),
                ],
              ),
            ),
            Positioned(
              right: 13,
              top: 13,
              child: ClickableAnimation(
                onTap: () {
                  isLiked.value = !isLiked.value;
                },
                child: Container(
                  width: 33,
                  height: 33,
                  decoration: ShapeDecoration(
                    color: isLiked.value
                        ? context.theme.colorScheme.secondary
                        : Colors.white,
                    shape: const OvalBorder(),
                    shadows: fixedShadow(context.theme.shadowColor),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    isLiked.value
                        ? Icons.favorite_outlined
                        : Icons.favorite_outline_rounded,
                    color: isLiked.value
                        ? context.theme.colorScheme.primary
                        : Colors.black,
                    size: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OpenContainerWrapper extends StatelessWidget {
  const _OpenContainerWrapper({
    required this.closedBuilder,
    required this.transitionType,
    required this.onClosed,
  });

  final CloseContainerBuilder closedBuilder;
  final ContainerTransitionType transitionType;
  final ClosedCallback<bool?> onClosed;

  @override
  Widget build(BuildContext context) {
    return OpenContainer<bool>(
      transitionType: transitionType,
      openBuilder: (BuildContext context, VoidCallback _) {
        return const ArticlePage();
      },
      onClosed: onClosed,
      tappable: false,
      closedBuilder: closedBuilder,
    );
  }
}
