import 'package:flutter/material.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/SkillCreateCV/skills_screen.dart';

class SkillsScreenFactory extends StatefulWidget {
  const SkillsScreenFactory({Key? key}) : super(key: key);

  @override
  State<SkillsScreenFactory> createState() => _SkillsScreenFactoryState();
}

class _SkillsScreenFactoryState extends State<SkillsScreenFactory> {
  // 🕹️ إدارة الـ Controllers والـ State في مكان معزول عن الـ UI
  final TextEditingController jobSkillController = TextEditingController();
  final TextEditingController subSkillsController = TextEditingController();
  String? currentSelectedLevel;

  final List<String> levels = [
    'Beginner',
    'Intermediate',
    'Advanced',
    'Expert'
  ];

  @override
  void dispose() {
    jobSkillController.dispose();
    subSkillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SkillsScreen(
      skillController: jobSkillController,
      subSkillsController: subSkillsController,
      selectedSkillLevel: currentSelectedLevel,
      skillLevels: levels,
      onLevelChanged: (newValue) {
        setState(() {
          currentSelectedLevel = newValue;
        });
      },
      onDonePressed: () {
        // 🔌🔌 هنا مكان ربط الـ API بتاع المهارات فوراً يابو الصحاب 🔌🔌
        print("--- Skills API Triggered ---");
        print("Skill Name: ${jobSkillController.text}");
        print("Sub Skills: ${subSkillsController.text}");
        print("Skill Level: $currentSelectedLevel");
      },
    );
  }
}
