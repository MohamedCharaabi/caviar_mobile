import 'dart:convert';
import 'dart:io';

import 'package:caviar/core/enums/gender.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod/riverpod.dart';

final profileEditProvider = StateNotifierProvider.autoDispose((ref) {
  return ProfileEdit();
});

class ProfileEdit extends StateNotifier<ProfileEditState> {
  ProfileEdit() : super(ProfileEditState());

  ProfileEditState get state => super.state;

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateMobile(String mobile) {
    state = state.copyWith(mobile: mobile);
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updateBirthday(String birthday) {
    state = state.copyWith(birthday: birthday);
  }

  void updateGender(Gender sex) {
    state = state.copyWith(gender: sex);
  }

  void _updateProfileImage(String profileImage) {
    state = state.copyWith(profileImage: profileImage);
  }

  Future<void> updateProfileImage() async {
    final selectedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (selectedImage != null) {
      final imageFile = File(selectedImage.path);
      final imageBytes = await imageFile.readAsBytes();
      final imageBase64 = base64Encode(imageBytes);
      _updateProfileImage(imageBase64);
    }
  }
}

class ProfileEditState {
  ProfileEditState({
    this.name,
    this.mobile,
    this.email,
    this.birthday,
    this.gender,
    this.profileImage,
  });

  final String? name;
  final String? mobile;
  final String? email;
  final String? birthday;
  final Gender? gender;
  final String? profileImage;

  ProfileEditState copyWith({
    String? name,
    String? mobile,
    String? email,
    String? birthday,
    Gender? gender,
    String? profileImage,
  }) {
    return ProfileEditState(
      name: name ?? this.name,
      mobile: mobile ?? this.mobile,
      email: email ?? this.email,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}
