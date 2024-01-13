import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:shimmer/shimmer.dart';

class SearchResultItem extends StatelessWidget {
  const SearchResultItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final imageWidth = width * 0.25;
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl:
                  'https://futuredish.com/wp-content/uploads/2021/04/Tofu-Jjageuli-7-6.jpg',
              height: imageWidth,
              width: imageWidth,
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
          const Gutter(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                width: width - imageWidth - 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Korean Tofu',
                      style: context.theme.textTheme.titleMedium,
                    ),
                    Text(
                      '12dt',
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '122 Likes',
                style: context.theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  // color: const Color(0xFF63615C),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Gutter(),
              Text(
                'Lorem ipsum dolor sit amet co...',
                style: context.theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  // color: const Color(0xFF63615C),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
