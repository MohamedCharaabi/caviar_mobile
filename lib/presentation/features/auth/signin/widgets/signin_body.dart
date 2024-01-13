import 'dart:io';

import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SigninBody extends StatelessWidget {
  const SigninBody({super.key});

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
              size: Size(width, width * 0.9465648854961832),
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
                        // GoRouter.of(context).pop();
                      },
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      'Login to my account',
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
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'I forgot my password ',
                  style: context.theme.textTheme.bodyMedium,
                ),
                TextSpan(
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      // GoRouter.of(context).push(RouterPaths.resetPassword);
                    },
                  text: 'reset it',
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ).hPadding(15),
          const SizedBox(height: 20),
          Center(
            child: Container(
              width: 297,
              height: 54,
              decoration: ShapeDecoration(
                color: context.theme.colorScheme.secondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                shadows: fixedShadow(context.theme.shadowColor),
              ),
              child: InkWell(
                onTap: () {
                  GoRouter.of(context).go(RouterPaths.home);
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
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'I don’t have an account, ',
                  style: context.theme.textTheme.bodyMedium,
                ),
                TextSpan(
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      GoRouter.of(context).push(RouterPaths.signup);
                    },
                  text: 'create one',
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ).hPadding(15),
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
      ..moveTo(size.width * -0.1094148, size.height * 0.4233871)
      ..lineTo(size.width * -0.3854962, size.height * -0.4233871)
      ..lineTo(size.width * 1.052163, size.height * -0.4233871)
      ..cubicTo(
        size.width * 1.052163,
        size.height * -0.4233871,
        size.width * 1.089059,
        size.height * 0.3763441,
        size.width * 1.059796,
        size.height * 0.5564516,
      )
      ..cubicTo(
        size.width * 1.030534,
        size.height * 0.7365591,
        size.width * 0.9821883,
        size.height * 1.001344,
        size.width * 0.7430025,
        size.height * 0.9758065,
      )
      ..cubicTo(
        size.width * 0.5038168,
        size.height * 0.9502688,
        size.width * 0.5267176,
        size.height * 0.7083333,
        size.width * 0.3791349,
        size.height * 0.6545699,
      )
      ..cubicTo(
        size.width * 0.2315522,
        size.height * 0.6008065,
        size.width * 0.2111959,
        size.height * 0.7688172,
        size.width * 0.1081425,
        size.height * 0.7782258,
      )
      ..cubicTo(
        size.width * 0.005089059,
        size.height * 0.7876344,
        size.width * -0.1094148,
        size.height * 0.4233871,
        size.width * -0.1094148,
        size.height * 0.4233871,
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
