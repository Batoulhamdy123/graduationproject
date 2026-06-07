import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/SkillCreateCV/SkillWidget/skill_level_dropdown.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/cv_form_text_field.dart';

class SkillsScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  // 📝 بنستقبل الـ Controllers والبيانات من الفاكتوري بره عشان الـ API
  final TextEditingController skillController;
  final TextEditingController subSkillsController;
  final String? selectedSkillLevel;
  final List<String> skillLevels;
  final ValueChanged<String?> onLevelChanged;
  final VoidCallback onDonePressed;

  SkillsScreen({
    Key? key,
    required this.skillController,
    required this.subSkillsController,
    required this.selectedSkillLevel,
    required this.skillLevels,
    required this.onLevelChanged,
    required this.onDonePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Skills',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            // 1️⃣ حقل اسم المهارة
            CvFormTextField(
              label: 'Skill',
              hint: 'Enter skill',
              controller: skillController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a skill';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 2️⃣ حقل المهارات الفرعية
            CvFormTextField(
              label: 'Information / Sub-skills',
              hint: 'Enter Information or sub-skills',
              controller: subSkillsController,
              isDescription: true,
            ),
            const SizedBox(height: 16),

            // 3️⃣ الـ Dropdown المستدعى من الملف الأول
            SkillLevelDropdown(
              value: selectedSkillLevel,
              items: skillLevels,
              onChanged: onLevelChanged,
              validator: (value) {
                if (value == null) {
                  return 'Please select your skill level';
                }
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
                    onDonePressed(); // استدعاء دالة الـ API الخارجية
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
