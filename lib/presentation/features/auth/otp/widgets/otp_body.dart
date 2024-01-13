import 'dart:io';

import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/features/auth/otp/widgets/otp_form.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// {@template otp_body}
/// Body of the OtpPage.
///
/// Add what it does
/// {@endtemplate}
class OtpBody extends StatelessWidget {
  /// {@macro otp_body}
  const OtpBody({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          SizedBox(
            width: width,
            height: height * .5,
            child: CustomPaint(
              size: Size(width, width * 1.2951653944020356),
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
                      'Verify your number',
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
            'A message containing a code will be sent to your phone number, please enter it in these boxes.',
            style: context.theme.textTheme.bodySmall?.copyWith(
              fontSize: 14,
            ),
          ).hPadding(15),

          const SizedBox(height: 25),

          /// OTP
          OtpForm(
            onChanged: (value) {},
          ),

          // const Spacer(),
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
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * -0.2569975, size.height * 0.9842829)
      ..lineTo(size.width * -0.2480916, size.height * -0.09233792)
      ..lineTo(size.width * 1.120865, size.height * -0.09233792)
      ..lineTo(size.width * 1.120865, size.height * 0.003929273)
      ..cubicTo(
        size.width * 1.120865,
        size.height * 0.003929273,
        size.width * 0.9580153,
        size.height * 0.7180747,
        size.width * 0.7938931,
        size.height * 0.6817289,
      )
      ..cubicTo(
        size.width * 0.6297710,
        size.height * 0.6453831,
        size.width * 0.8473282,
        size.height * 0.5353635,
        size.width * 0.6666667,
        size.height * 0.5078585,
      )
      ..cubicTo(
        size.width * 0.4860051,
        size.height * 0.4803536,
        size.width * 0.5330789,
        size.height * 0.8398821,
        size.width * 0.3651399,
        size.height * 0.8330059,
      )
      ..cubicTo(
        size.width * 0.1972010,
        size.height * 0.8261297,
        size.width * 0.3193384,
        size.height * 0.5874263,
        size.width * 0.1323155,
        size.height * 0.5648330,
      )
      ..cubicTo(
        size.width * -0.05470738,
        size.height * 0.5422397,
        size.width * -0.2569975,
        size.height * 0.9842829,
        size.width * -0.2569975,
        size.height * 0.9842829,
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
