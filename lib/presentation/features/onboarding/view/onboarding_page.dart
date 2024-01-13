import 'dart:developer';
import 'dart:math' as math;
import 'dart:math';
import 'dart:ui';

import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/features/onboarding/widgets/linear_cut.dart';
import 'package:caviar/presentation/features/onboarding/widgets/next_button_shape.dart';
import 'package:caviar/presentation/features/onboarding/widgets/onboarding_body.dart';
import 'package:caviar/presentation/features/onboarding/widgets/vertical_cut.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends HookWidget {
  const OnboardingPage({super.key});

  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const OnboardingPage());
  }

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final currentIndex = useState(0);
    const pagesCount = 3;
    final firstPageAnimationController = useAnimationController(
      duration: 1.seconds,
    );
    final secondPageAnimationController = useAnimationController(
      duration: 1.seconds,
    );

    void onNextButtonClicked() {
      if (currentIndex.value == 0) {
        firstPageAnimationController
          ..forward()
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              currentIndex.value++;
              if (pagesCount == currentIndex.value) {
                GoRouter.of(context).push(RouterPaths.home);
              }
            }
          });
      } else if (currentIndex.value == 1) {
        secondPageAnimationController
          ..forward()
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              currentIndex.value++;
              if (pagesCount == currentIndex.value) {
                GoRouter.of(context).push(RouterPaths.home);
              }
            }
          });
      }
    }

    return const Scaffold(
      // floatingActionButton: SizedBox(
      //   height: width * .2,
      //   width: width * .2,
      //   child: CustomPaint(
      //     painter: NextButtonCustomPainter(),
      //     child: Center(
      //       child: ClickableAnimation(
      //         onTap: onNextButtonClicked,
      //         child: const Padding(
      //           padding: EdgeInsets.all(20),
      //           child: Icon(
      //             Icons.arrow_forward_outlined,
      //             size: 33,
      //             color: Colors.black,
      //           ),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      body: OnBoardingChallenge(),
      //  Stack(
      //   children: [
      //     LinearCut(
      //       animationController: secondPageAnimationController,
      //     ),
      //     VerticalPageCut(
      //       animationController: firstPageAnimationController,
      //     ),
      //   ],
      // ),
    );
  }
}

class OnBoardingChallenge extends HookWidget {
  const OnBoardingChallenge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    final currentIndex = useState(0);
    const animationDuration = Duration(milliseconds: 1500);
    final animationController = useAnimationController(
      duration: animationDuration,
    );

    final animation = useAnimation(
      Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: animationController,
          curve: Curves.easeInOut,
        ),
      ),
    );

    return ThemeProvider(
      duration: animationDuration,
      initTheme: ThemeData(
        primaryColor: Colors.blue,
        brightness: Brightness.light,
      ),
      builder: (context, theme) => SizedBox.expand(
        child: Stack(
          alignment: const Alignment(.9, .9),
          children: <Widget>[
            ThemeSwitchingAreaCustom(
              child: Container(
                width: width,
                height: height,
                color: theme.primaryColor,
                // decoration: BoxDecoration(
                //   boxShadow: fixedShadow(Colors.black),
                // ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Flexible',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 55),
                    )
                        .animate(
                          controller: animationController,
                          autoPlay: false,
                        )
                        // .fade(
                        //   begin: 0,er'''tyy
                        //   end: 1,
                        //   duration: animationDuration,
                        // )
                        .slideY(begin: -1, end: 0, duration: animationDuration),
                    const Text(
                      'payment',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 55),
                    )
                        .animate(
                          controller: animationController,
                          autoPlay: false,
                        )
                        // .fade(
                        //   begin: 0,
                        //   end: 1,
                        // )
                        .slideY(
                          begin: -1,
                          end: 0,
                        ),
                    const Gutter(),
                    const Text(
                      'Get your payment when you want',
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 20,
                      ),
                    ).animate(
                      controller: animationController,
                      autoPlay: false,
                    ),
                    // .fade(
                    //   begin: 0,
                    //   end: 1,
                    // )
                    // .slideY(
                    //   begin: 0,
                    //   end: 1,
                    // ),
                  ],
                ).hPadding(15),
              ),
            ),
            ThemeSwitcher(
              builder: (context) => ClickableAnimation(
                onTap: () {
                  final colors = [
                    Colors.blue,
                    Colors.red,
                    Colors.green,
                    Colors.amber,
                    Colors.purple,
                    Colors.pink,
                    Colors.orange,
                    Colors.teal,
                    Colors.indigo,
                    Colors.cyan,
                    Colors.brown,
                    Colors.grey,
                  ];

                  final randomColor =
                      colors[math.Random().nextInt(colors.length)];

                  final newTheme = ThemeData(
                    primaryColor: randomColor,
                  );
                  ThemeSwitcher.of(context).changeTheme(
                    theme: newTheme,
                  );

                  // currentIndex.value++;
                  if (animationController.isCompleted) {
                    animationController
                      ..reset()
                      ..forward(from: 0);
                  } else {
                    animationController.forward();
                    // ..repeat();
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  alignment: Alignment.bottomRight,
                  width: width * .15,
                  height: width * .15,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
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

class ThemeSwitchingAreaCustom extends StatelessWidget {
  const ThemeSwitchingAreaCustom({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final model = ThemeModelInheritedNotifier.of(context);
    // Widget resChild;
    Widget child;
    if (model.oldTheme == null || model.oldTheme == model.theme) {
      child = _getPage(model.theme);
    } else {
      late final Widget firstWidget;
      late final Widget animWidget;
      if (model.isReversed) {
        firstWidget = _getPage(model.theme);
        animWidget = RawImage(image: model.image);
      } else {
        firstWidget = RawImage(image: model.image);
        animWidget = _getPage(model.theme);
      }
      child = Stack(
        children: [
          Container(
            key: const ValueKey('ThemeSwitchingAreaFirstChild'),
            child: firstWidget,
          ),
          AnimatedBuilder(
            key: const ValueKey('ThemeSwitchingAreaSecondChild'),
            animation: model.controller,
            child: animWidget,
            builder: (_, child) {
              debugPrint(
                  'offset: ${model.switcherOffset} /// sizeRate: ${model.controller.value}');

              return ClipPath(
                clipper: ThemeSwitcherClipperBridge(
                  clipper: const ThemeSwitcherCircleClipperCustom(),
                  offset: model.switcherOffset,
                  sizeRate: .3, //model.controller.value,
                ),
                child: child,
              );

              return CustomPaint(
                painter: CustomPainters(
                  circleOffset: model.switcherOffset,
                  sizeRate: .4, // model.controller.value,
                ),
                // clipper:
                // ThemeSwitcherClipperBridge(
                //   clipper: const ThemeSwitcherCircleClipperCustom(),
                //   offset: model.switcherOffset,
                // sizeRate: model.controller.value,
                // ),
                child: child,
              );
            },
          ),
        ],
      );
    }

    return Material(child: child);
  }

  Widget _getPage(ThemeData brandTheme) {
    return Theme(
      key: const ValueKey('ThemeSwitchingAreaPage'),
      data: brandTheme,
      child: child,
    );
  }
}

class CustomPainters extends CustomPainter {
  CustomPainters({
    required this.circleOffset,
    super.repaint,
    this.sizeRate,
  });

  final Offset circleOffset;
  final double? sizeRate;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final path = Path()
      ..addOval(
        Rect.fromCircle(
          center: circleOffset,
          radius: lerpDouble(0, _calcMaxRadius(size, circleOffset), sizeRate!)!,
        ),
      );
    canvas
      // ..drawShadow(path, Colors.black, 4, true)
      ..drawPath(path, paint);

    // final random = math.Random();
    // final x = random.nextInt(size.width.toInt()).toDouble();
    // final y = random.nextInt(size.height.toInt()).toDouble();
    // final radius = random.nextInt(100).toDouble();
    // canvas.drawCircle(circleOffset, radius, paint);
  }

  static double _calcMaxRadius(Size size, Offset center) {
    final w = max(center.dx, size.width - center.dx);
    final h = max(center.dy, size.height - center.dy);
    return sqrt(w * w + h * h);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

@immutable
class ThemeSwitcherCircleClipperCustom implements ThemeSwitcherClipper {
  const ThemeSwitcherCircleClipperCustom();

  @override
  Path getClip(Size size, Offset? offset, double? sizeRate) {
    return Path()
      ..addOval(
        Rect.fromCircle(
          center: offset!,
          radius: lerpDouble(0, _calcMaxRadius(size, offset), sizeRate!)!,
        ),
      );
  }

  @override
  bool shouldReclip(
      CustomClipper<Path> oldClipper, Offset? offset, double? sizeRate) {
    return true;
  }

  static double _calcMaxRadius(Size size, Offset center) {
    final w = max(center.dx, size.width - center.dx);
    final h = max(center.dy, size.height - center.dy);
    return sqrt(w * w + h * h);
  }
}

class ThemeSwitcherClipperBridge extends CustomClipper<Path> {
  const ThemeSwitcherClipperBridge({
    required this.sizeRate,
    required this.offset,
    required this.clipper,
  });

  final double sizeRate;
  final Offset offset;
  final ThemeSwitcherClipper clipper;

  @override
  Path getClip(Size size) {
    return clipper.getClip(size, offset, sizeRate);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return clipper.shouldReclip(oldClipper, offset, sizeRate);
  }

  // @override
  // void paint(Canvas canvas, Size size) {
  //   final paint = Paint()
  //     ..color = Colors.black
  //     ..style = PaintingStyle.fill;

  //   debugPrint('offset: $offset ,sizeRate: $sizeRate');
  //   final newSize = Size(size.width * sizeRate, size.height * sizeRate);
  //   final path = clipper.getClip(newSize, offset, .3);

  //   canvas
  //     // ..drawShadow(path, Colors.black, 4, true)
  //     ..drawPath(path, paint);
  // }

  // @override
  // bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
