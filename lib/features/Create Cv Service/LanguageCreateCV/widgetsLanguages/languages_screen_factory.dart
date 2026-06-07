import 'package:flutter/material.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/LanguageCreateCV/languages_screen.dart';

class LanguagesScreenFactory extends StatefulWidget {
  const LanguagesScreenFactory({Key? key}) : super(key: key);

  @override
  State<LanguagesScreenFactory> createState() => _LanguagesScreenFactoryState();
}

class _LanguagesScreenFactoryState extends State<LanguagesScreenFactory> {
  final TextEditingController languageController = TextEditingController();
  final TextEditingController additionalInfoController =
      TextEditingController();
  String? currentSelectedLevel;

  // 📝 قائمة مستويات اللغات المعتمدة
  final List<String> languageLevels = [
    'Native Speaker',
    'Fluent (C2)',
    'Advanced (C1)',
    'Upper Intermediate (B2)',
    'Intermediate (B1)',
    'Elementary (A2)',
    'Beginner (A1)',
  ];

  @override
  void dispose() {
    languageController.dispose();
    additionalInfoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LanguagesScreen(
      languageController: languageController,
      additionalInfoController: additionalInfoController,
      selectedLevel: currentSelectedLevel,
      languageLevels: languageLevels,
      onLevelChanged: (newValue) {
        setState(() {
          currentSelectedLevel = newValue;
        });
      },
      onDonePressed: () {
        // 🔌 جاهز لربط API اللغات
        print("--- Languages API Triggered ---");
        print("Language: ${languageController.text}");
        print("Level: $currentSelectedLevel");
      },
    );
  }
}
