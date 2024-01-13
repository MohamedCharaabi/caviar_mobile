import 'package:caviar/presentation/features/auth/signin/widgets/signin_body.dart';
import 'package:flutter/material.dart';

/// {@template signin_page}
/// A description for SigninPage
/// {@endtemplate}
class SigninPage extends StatelessWidget {
  /// {@macro signin_page}
  const SigninPage({super.key});

  /// The static route for SigninPage
  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const SigninPage());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SigninBody(),
    );
  }
}
