import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';

class ReviewsTab extends StatelessWidget {
  const ReviewsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(
            bottom: 15,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: const BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const Gutter(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Ali Toonsi',
                          style: context.theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '3d ago',
                          style: context.theme.textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 9),
                    SizedBox(
                      height: height * .12,
                      child: RichText(
                        maxLines: 6,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia, estiae quas vel sint commodi repudiandae consequuntur voluptatum laborum. ',
                              style: context.theme.textTheme.bodySmall
                                  ?.copyWith(fontSize: 14),
                            ),
                            TextSpan(
                              text: 'read more',
                              style:
                                  context.theme.textTheme.bodySmall?.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF63615C),
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ).hPadding(15);
  }
}
