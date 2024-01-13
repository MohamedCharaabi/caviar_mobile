import 'dart:io';

import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/string.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/square_button.dart';
import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/profile_edit/widgets/profile_edit_body.dart';
import 'package:go_router/go_router.dart';

class ProfileEditPage extends StatelessWidget {
  const ProfileEditPage({super.key});

  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const ProfileEditPage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight + 15,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15, top: 15, bottom: 15),
          child: ClickableAnimation(
            onTap: () => GoRouter.of(context).pop(),
            child: SquareButton(
              width: 33,
              icon: Platform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          context.loc.edit_profile.capitalizeFirstOfEach(),
          style: context.theme.textTheme.titleMedium?.copyWith(fontSize: 18),
        ),
      ),
      body: ProfileEditBody(),
    );
  }
}
