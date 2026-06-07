import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/HomePage/homePage.dart';
import 'package:graduationproject/features/MainScreen/MainScreen.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/Notification/NotificationsScreen.dart';

import 'package:graduationproject/features/Remaining%20services/PersonalityQuestionServices/PersonalityTestScreen.dart';
import 'package:graduationproject/widget/JobOptionsMenu.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        home: JobOptionsMenu());
  }
}
