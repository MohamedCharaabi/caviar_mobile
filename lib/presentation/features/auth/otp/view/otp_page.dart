import 'package:caviar/presentation/features/auth/otp/widgets/otp_body.dart';
import 'package:flutter/material.dart';

/// {@template otp_page}
/// A description for OtpPage
/// {@endtemplate}
class OtpPage extends StatelessWidget {
  /// {@macro otp_page}
  const OtpPage({super.key});

  /// The static route for OtpPage
  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const OtpPage());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: OtpBody(),
    );
  }
}
