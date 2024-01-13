import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
    required this.searchController,
    this.onTap,
    // required this.width,
  });

  final TextEditingController searchController;
  final VoidCallback? onTap;
  // final double width;

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    return Hero(
      tag: 'search',
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 42,
              child: TextFormField(
                readOnly: true,
                controller: searchController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(55),
                      topRight: Radius.circular(5),
                      bottomLeft: Radius.circular(55),
                      bottomRight: Radius.circular(5),
                    ),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(55),
                      topRight: Radius.circular(5),
                      bottomLeft: Radius.circular(55),
                      bottomRight: Radius.circular(5),
                    ),
                  ),
                  fillColor: context.theme.colorScheme.primaryContainer,
                  hintText: 'Search here',
                  hintStyle: context.theme.textTheme.bodyMedium!.copyWith(
                    color: context.theme.hintColor,
                  ),
                ),
                onTap: () {
                  onTap?.call();

                  // GoRouter.of(context).push(RouterPaths.search);
                },
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: width * .15,
            height: 42,
            decoration: const ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                    // width: A0,
                    ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(5),
                  topRight: Radius.circular(55),
                  bottomLeft: Radius.circular(5),
                  bottomRight: Radius.circular(55),
                ),
              ),
              // shadows: fixedShadow(context.theme.shadowColor),
            ),
            child: const Icon(Icons.search, color: Colors.black),
          )
        ],
      ).hPadding(15),
    );
  }
}
