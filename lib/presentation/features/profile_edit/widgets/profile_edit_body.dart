import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/core/extensions/widget.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:caviar/presentation/widgets/labeled_text_form_field.dart';
import 'package:caviar/presentation/widgets/recrangle_button.dart';
import 'package:drop_shadow/drop_shadow.dart';
import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/profile_edit/provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class ProfileEditBody extends HookConsumerWidget {
  /// {@macro profile_edit_body}
  const ProfileEditBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileEditState = ref.watch(profileEditProvider.notifier);
    final height = context.height;
    final width = context.width;
    final buttonSlideController =
        useAnimationController(duration: const Duration(milliseconds: 400));
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final nameController = useTextEditingController();
    final mobileController = useTextEditingController();
    final emailController = useTextEditingController();
    final birthdayController = useTextEditingController();

    void onFormChanged() {
      if (formKey.currentState?.validate() ?? false) {
        if (buttonSlideController.isDismissed) {
          buttonSlideController.forward();
        }
      }
    }

    Future<void> onBirthdayClick() async {
      final selectedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
      );
      if (context.mounted && selectedDate != null) {
        birthdayController.text =
            '${selectedDate.year}-${selectedDate.month}-${selectedDate.day}';
      }
    }

    return Form(
      key: formKey,
      onChanged: onFormChanged,
      child: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const Gutter(),
            SizedBox(
              width: width * .4,
              height: width * .4,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SizedBox(
                      height: width * 0.4,
                      width: width * 0.4,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(width * 0.4),
                        child: profileEditState.state.profileImage != null
                            ? Image.memory(
                                base64Decode(
                                  profileEditState.state.profileImage!,
                                ),
                                fit: BoxFit.cover,
                              )
                            : CachedNetworkImage(
                                imageUrl:
                                    'https://t4.ftcdn.net/jpg/03/64/21/11/360_F_364211147_1qgLVxv1Tcq0Ohz3FawUfrtONzz8nq3e.jpg',
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ClickableAnimation(
                      onTap: () => ref
                          .read(profileEditProvider.notifier)
                          .updateProfileImage(),
                      borderRadius: BorderRadius.circular(55),
                      child: DecoratedBox(
                        decoration: ShapeDecoration(
                          color: const Color(0xFFD62D2E),
                          shape: const OvalBorder(
                            side: BorderSide(width: 1, color: Colors.white),
                          ),
                          shadows: fixedShadow(context.theme.shadowColor),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(10),
                          child: Icon(
                            Icons.edit,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gutter(),
            const Gutter(),
            LabeledTextFormField(
              label: 'Name',
              initialValue: 'Chris',
              controller: nameController,
            ).hPadding(15),
            const Gutter(),
            LabeledTextFormField(
              label: 'Mobile',
              keyboardType: TextInputType.phone,
              readOnly: true,
              initialValue: '010-1234-5678',
              controller: mobileController,
              suffixWidget: Text(
                'Change',
                style: context.theme.textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: context.theme.colorScheme.primary,
                ),
              ),
            ).hPadding(15),
            const Gutter(),
            LabeledTextFormField(
              label: 'Email',
              initialValue: 'example@example.com',
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
            ).hPadding(15),
            const Gutter(),
            LabeledTextFormField(
              label: 'Birthday',
              initialValue: '1990-01-01',
              keyboardType: TextInputType.datetime,
              readOnly: true,
              onTap: onBirthdayClick,
              controller: birthdayController,
            ).hPadding(15),
            const Gutter(),
            const LabeledTextFormField(
              label: 'Gender',
              initialValue: 'Male',
            ).hPadding(15),
            const Gutter(),
            const Gutter(),
            ClickableAnimation(
              borderRadius: BorderRadius.circular(12),
              child: RectangleButton(
                text: 'Update Profile',
                width: width * .7,
              ),
            )
                .animate(controller: buttonSlideController, autoPlay: false)
                .slideY(
                  begin: height,
                  end: 0,
                  curve: Curves.easeOut,
                ),
            const Gutter(),
          ],
        ),
      ),
    );
  }
}
