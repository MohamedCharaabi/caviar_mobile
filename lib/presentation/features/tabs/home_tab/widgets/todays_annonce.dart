import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:shimmer/shimmer.dart';

class TodaysAnnonces extends HookWidget {
  const TodaysAnnonces({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final isLoading = useState(true);
    void load() {
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
          isLoading.value = false;
        }
      });
    }

    useEffect(() {
      load();
      return () {};
    }, []);

    return SizedBox(
      height: width * .6 * 81 / 211,
      child: isLoading.value
          ? Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final int i in [0, 1, 2])
                      Container(
                        width: width * .6,
                        height: width * .6 * 81 / 211,
                        margin: EdgeInsets.only(
                          left: i == 0 ? 15 : 0,
                          bottom: 8,
                          right: 15,
                        ),
                        decoration: ShapeDecoration(
                          // color: Colors.red,
                          color: const Color(0xFFD9D9D9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          shadows: fixedShadow(context.theme.shadowColor),
                        ),
                      ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  width: width * .6,
                  height: width * .6 * 81 / 211,
                  margin: EdgeInsets.only(
                    left: index == 0 ? 15 : 0,
                    bottom: 8,
                    right: 15,
                  ),
                  decoration: ShapeDecoration(
                    color: const Color(0xFFD9D9D9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    shadows: fixedShadow(context.theme.shadowColor),
                  ),
                );
              },
            ),
    );
  }
}
