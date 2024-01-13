import 'dart:io';

import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupBody extends StatelessWidget {
  const SignupBody({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: width,
            height: height * .5,
            child: CustomPaint(
              size: Size(
                width,
                width * 1.0432569974554708,
              ),
              painter: RPSCustomPainter(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const SizedBox(height: kToolbarHeight),
                    SquareButton(
                      width: width * .13,
                      icon: Platform.isIOS
                          ? Icons.arrow_back_ios
                          : Icons.arrow_back,
                      onPressed: () {
                        GoRouter.of(context).pop();
                      },
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      'Create an account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: StringConstants.roboto,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
          Text(
            'Phone number',
            style: context.theme.textTheme.bodyMedium,
          ).hPadding(15),
          const SizedBox(height: 10),
          Container(
            width: width,
            height: 60,
            padding: const EdgeInsets.all(5),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 0.50),
                borderRadius: BorderRadius.circular(30),
              ),
              shadows: fixedShadow(context.theme.shadowColor),
            ),
            child: TextFormField(
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black,
              ),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                hintText: 'Enter your phone number',
                prefixIcon: Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: context.theme.colorScheme.primary,
                    shape: const OvalBorder(),
                  ),
                  child: Icon(
                    Icons.phone,
                    color: context.theme.colorScheme.secondary,
                  ),
                ),
              ),
            ),
          ).hPadding(15),
          const SizedBox(height: 20),
          Text(
            'Fullname',
            style: context.theme.textTheme.bodyMedium,
          ).hPadding(15),
          const SizedBox(height: 10),
          Container(
            width: width,
            height: 60,
            padding: const EdgeInsets.all(5),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 0.50),
                borderRadius: BorderRadius.circular(30),
              ),
              shadows: fixedShadow(context.theme.shadowColor),
            ),
            child: TextFormField(
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black,
              ),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                hintText: 'Enter your fullname',
                prefixIcon: Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: context.theme.colorScheme.primary,
                    shape: const OvalBorder(),
                  ),
                  child: Icon(
                    Icons.phone,
                    color: context.theme.colorScheme.secondary,
                  ),
                ),
              ),
            ),
          ).hPadding(15),
          const SizedBox(height: 20),
          Text(
            'Password',
            style: context.theme.textTheme.bodyMedium,
          ).hPadding(15),
          const SizedBox(height: 10),
          Container(
            width: width,
            height: 60,
            padding: const EdgeInsets.all(5),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 0.50),
                borderRadius: BorderRadius.circular(30),
              ),
              shadows: fixedShadow(context.theme.shadowColor),
            ),
            child: TextFormField(
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black,
              ),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                hintText: 'Enter your password',
                prefixIcon: Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: context.theme.colorScheme.primary,
                    shape: const OvalBorder(),
                  ),
                  child: Icon(
                    Icons.lock,
                    color: context.theme.colorScheme.secondary,
                  ),
                ),
              ),
            ),
          ).hPadding(15),
          const SizedBox(height: 20),
          Center(
            child: Container(
              width: width * .8,
              height: 54,
              decoration: ShapeDecoration(
                color: context.theme.colorScheme.secondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                shadows: fixedShadow(context.theme.shadowColor),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () {
                  GoRouter.of(context).push(RouterPaths.otp);
                },
                child: Center(
                  child: Text(
                    'Continuer',
                    style: context.theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 18,
                      fontFamily: StringConstants.robotoCondenced,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * -0.1208651, size.height * 0.4756098)
      ..lineTo(size.width * -0.3969466, size.height * -0.2926829)
      ..lineTo(size.width * 1.040712, size.height * -0.2926829)
      ..cubicTo(
        size.width * 1.040712,
        size.height * -0.2926829,
        size.width * 1.077608,
        size.height * 0.4329268,
        size.width * 1.048346,
        size.height * 0.5963415,
      )
      ..cubicTo(
        size.width * 1.019084,
        size.height * 0.7597561,
        size.width * 0.9707379,
        size.height,
        size.width * 0.7315522,
        size.height * 0.9768293,
      )
      ..cubicTo(
        size.width * 0.4923664,
        size.height * 0.9536585,
        size.width * 0.5152672,
        size.height * 0.7341463,
        size.width * 0.3676845,
        size.height * 0.6853659,
      )
      ..cubicTo(
        size.width * 0.2201018,
        size.height * 0.6365854,
        size.width * 0.1997455,
        size.height * 0.7890244,
        size.width * 0.09669211,
        size.height * 0.7975610,
      )
      ..cubicTo(
        size.width * -0.006361323,
        size.height * 0.8060976,
        size.width * -0.1208651,
        size.height * 0.4756098,
        size.width * -0.1208651,
        size.height * 0.4756098,
      )
      ..close();

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xffD62D2E);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
