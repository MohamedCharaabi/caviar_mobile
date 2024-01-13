import 'dart:developer';
import 'dart:io';
import 'dart:ui';

import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/recrangle_button.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class QrCodeScanPage extends HookWidget {
  const QrCodeScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final qrKey = GlobalKey(debugLabel: 'QR');

    final height = context.height;
    final width = context.width;
    QRViewController? qrCodeController;

    void onQRViewCreated(QRViewController controller) {
      qrCodeController = controller;
      controller.scannedDataStream.listen((scanData) {
        log('[qrceode] scanData: $scanData');
      });
    }

    useEffect(
      () {
        return () {
          qrCodeController?.dispose();
        };
      },
      [],
    );

    return Scaffold(
      appBar: AppBar(
        leading: SquareButton(
          width: width * .1,
          icon: Platform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back,
          onPressed: () {
            GoRouter.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: <Widget>[
          const Gutter(),
          const Gutter(),
          Text(
            'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia',
            textAlign: TextAlign.center,
            style: context.theme.textTheme.bodyMedium?.copyWith(fontSize: 18),
          ),
          const Gutter(),
          const Gutter(),
          CustomPaint(
            painter: CamViewPaint(),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: width * .6,
                  width: width * .6,
                  child: QRView(
                    key: qrKey,
                    onQRViewCreated: onQRViewCreated,
                  ),
                ),
              ),
            ),
          ),
          const Gutter(),
          const Gutter(),
          const Gutter(),
          Text(
            context.loc.or_enter_the_code_manualy.capitalizeFirst(),
            textAlign: TextAlign.center,
            style: context.theme.textTheme.bodyMedium?.copyWith(fontSize: 18),
          ),
          const Gutter(),
          const Gutter(),
          Container(
            height: height * .05,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: ShapeDecoration(
              color: context.theme.colorScheme.primaryContainer,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  width: 0.50,
                  color: Colors.black.withOpacity(0.800000011920929),
                ),
                borderRadius: BorderRadius.circular(55),
              ),
              shadows: fixedShadow(context.theme.shadowColor),
            ),
            child: TextFormField(
              style: context.theme.textTheme.bodyMedium,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                hintText: context.loc.enter_code.capitalizeFirst(),
                hintStyle: context.theme.textTheme.bodyMedium!.copyWith(
                  color: context.theme.hintColor,
                ),
              ),
            ),
          ).hPadding(15),
          const Gutter(),
          const Gutter(),
          ClickableAnimation(
            borderRadius: BorderRadius.circular(12),
            child: RectangleButton(
              text: context.loc.pay.toUpperCase(),
              width: width * .8,
            ),
          ),
        ],
      ).hPadding(15),
    );
  }
}

class CamViewPaint extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final height = size.height;
    final width = size.width;

    final center = Offset(size.width / 2, size.height / 2);

    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final topLeftPath = Path()
      ..moveTo(0, center.dy / 2)
      ..cubicTo(0, 0, 0, 0, center.dx / 2, 0);

    final topRightPath = Path()
      ..moveTo(width * .75, 0)
      ..cubicTo(width, 0, width, 0, width, center.dy / 2);

    final bottomLeftPath = Path()
      ..moveTo(0, height * .75)
      ..cubicTo(0, height, 0, height, center.dx / 2, height);

    final bottmRightPath = Path()
      ..moveTo(width * .75, height)
      ..cubicTo(width, height, width, height, width, center.dy * 1.5);

    canvas
      ..drawPath(topLeftPath, paint)
      ..drawPath(topRightPath, paint)
      ..drawPath(bottmRightPath, paint)
      ..drawPath(bottomLeftPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
