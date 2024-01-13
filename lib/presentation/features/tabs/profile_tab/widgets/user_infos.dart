import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserInfos extends StatelessWidget {
  const UserInfos({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82,
      child: Row(
        children: <Widget>[
          Container(
            decoration: const ShapeDecoration(
              color: Color(0xFFD9D9D9),
              shape: OvalBorder(),
              shadows: [
                BoxShadow(
                  color: Color(0x3F000000),
                  blurRadius: 4,
                  offset: Offset(0, 4),
                ),
              ],
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                  "https://t4.ftcdn.net/jpg/03/64/21/11/360_F_364211147_1qgLVxv1Tcq0Ohz3FawUfrtONzz8nq3e.jpg",
                ),
                fit: BoxFit.cover,
              ),
            ),
            width: 83,
            height: 82,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ali Toonsi',
                      style: context.theme.textTheme.bodySmall
                          ?.copyWith(fontSize: 14),
                    ),
                    const Spacer(),
                    ClickableAnimation(
                      onTap: () {
                        GoRouter.of(context).push(RouterPaths.profileEdit);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 21,
                          vertical: 5,
                        ),
                        decoration: ShapeDecoration(
                          color: context.theme.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          shadows: fixedShadow(context.theme.shadowColor),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          context.loc.edit,
                          style: context.theme.textTheme.bodySmall
                              ?.copyWith(fontSize: 14, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  'example@yahhoo.com',
                  style:
                      context.theme.textTheme.bodySmall?.copyWith(fontSize: 14),
                ),
                Text(
                  '+ 216 56234718',
                  style:
                      context.theme.textTheme.bodySmall?.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
