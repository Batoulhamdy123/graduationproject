import 'package:flutter/material.dart';

const String dummyUserName = 'Khloud Hany';
const String dummyUserEmail = 'mh2450879@gmail.com';
const String dummyUserAvatar = 'assets/images/profilePhoto.png';

class ProfileOption {
  final String title;
  final String iconPath;

  const ProfileOption({required this.title, required this.iconPath});
}

const List<ProfileOption> dummyProfileOptions = [
  ProfileOption(title: 'Settings', iconPath: 'assets/Icons/settingIcon.png'),
  ProfileOption(title: 'Saved', iconPath: 'assets/Icons/SavesIcon.png'),
  ProfileOption(
      title: 'Edit Profile', iconPath: 'assets/Icons/EditProfile.png'),
  ProfileOption(title: 'Theme', iconPath: 'assets/Icons/themeIcon.png'),
  ProfileOption(title: 'Q&A', iconPath: 'assets/Icons/Q&AIcon.png'),
  ProfileOption(
      title: 'Certificate', iconPath: 'assets/Icons/certifiacteIcon.png'),
  ProfileOption(
      title: 'Switch Account', iconPath: 'assets/Icons/SwitchIcon.png'),
];
