import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/LanguageCreateCV/widgetsLanguages/language_level_dropdown.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/cv_form_text_field.dart';

class LanguagesScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController languageController;
  final TextEditingController additionalInfoController;
  final String? selectedLevel;
  final List<String> languageLevels;
  final ValueChanged<String?> onLevelChanged;
  final VoidCallback onDonePressed;

  LanguagesScreen({
    Key? key,
    required this.languageController,
    required this.additionalInfoController,
    required this.selectedLevel,
    required this.languageLevels,
    required this.onLevelChanged,
    required this.onDonePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Languages',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            // 1️⃣ حقل اللغة
            CvFormTextField(
              label: 'Language',
              hint: 'Enter language',
              controller: languageController,
              validator: (value) {
                if (value == null || value.isEmpty)
                  return 'Please enter a language';
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 2️⃣ حقل معلومات إضافية (مثل TOEFL, IELTS)
            CvFormTextField(
              label: 'Additional information',
              hint: 'e.g. C2, 4+, TOFEL, IELTS,...',
              controller: additionalInfoController,
              isDescription: true,
            ),
            const SizedBox(height: 16),

            // 3️⃣ قائمة اختيار مستوى اللغة
            LanguageLevelDropdown(
              value: selectedLevel,
              items: languageLevels,
              onChanged: onLevelChanged,
              validator: (value) {
                if (value == null) return 'Please select your language level';
                return null;
              },
            ),
            const SizedBox(height: 40),

            // 🏁 زر الـ Done
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    onDonePressed();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF53B1C7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Cairo'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
