import 'package:flutter/material.dart';

// موديل بيانات البانر العلوي
class StrengthsBannerModel {
  final int topStrengths;
  final String strongestArea;
  final String strengthLevel;

  StrengthsBannerModel({
    required this.topStrengths,
    required this.strongestArea,
    required this.strengthLevel,
  });
}

// موديل المهارات المطلوبة (Top 3 Most Needed Skills)
class NeededSkillModel {
  final String title;
  final String subtitle;
  final String priorityText; // High, Medium, Low
  final double progressValue; // قيمة بين 0.0 و 1.0 لخط التحميل
  final Color progressColor;
  final Color tagColor;

  NeededSkillModel({
    required this.title,
    required this.subtitle,
    required this.priorityText,
    required this.progressValue,
    required this.progressColor,
    required this.tagColor,
  });
}

// موديل كروت القدرات (Your Top Abilities)
class AbilityCardModel {
  final String icon; // الـ Emoji أو الأيقونة
  final String title;
  final List<String> bulletPoints;

  AbilityCardModel({
    required this.icon,
    required this.title,
    required this.bulletPoints,
  });
}

// 📑 الداتا المؤقتة المطابقة للتصميم بالملي لحين الربط بالـ API
StrengthsBannerModel dummyStrengthsBanner = StrengthsBannerModel(
  topStrengths: 4,
  strongestArea: "UX research",
  strengthLevel: "Strong",
);

List<NeededSkillModel> dummyNeededSkills = [
  NeededSkillModel(
    title: "UX Problem Solving",
    subtitle: "Helps you get matched with top jobs",
    priorityText: "High",
    progressValue: 0.85,
    progressColor: const Color(0xFF22C55E), // اللون الأخضر للتصميم
    tagColor: const Color(0xFF22C55E),
  ),
  NeededSkillModel(
    title: "Design Systems",
    subtitle: "Boosts your chances for senior roles",
    priorityText: "Medium",
    progressValue: 0.50,
    progressColor: const Color(0xFF53B1C7), // اللون اللبني للتصميم
    tagColor: const Color(0xFF53B1C7),
  ),
  NeededSkillModel(
    title: "User Research & Testing",
    subtitle: "Essential for top design teams",
    priorityText: "Low",
    progressValue: 0.20,
    progressColor: const Color(0xFFEF4444), // اللون الأحمر للتصميم
    tagColor: const Color(0xFFEF4444),
  ),
];

List<AbilityCardModel> dummyAbilities = [
  AbilityCardModel(
    icon: "🎨",
    title: "UI Skills",
    bulletPoints: [
      "UX Problem Solving",
      "User Research",
      "Interaction Design",
      "User Flows"
    ],
  ),
  AbilityCardModel(
    icon: "🧠",
    title: "UX Skills",
    bulletPoints: [
      "UX Problem Solving",
      "User Research",
      "Interaction Design",
      "User Flows"
    ],
  ),
  AbilityCardModel(
    icon: "🤝",
    title: "Soft Skills",
    bulletPoints: [
      "Communication",
      "Problem Solving",
      "Adaptability",
      "Time Management"
    ],
  ),
  AbilityCardModel(
    icon: "🛠️",
    title: "Tools",
    bulletPoints: ["Figma", "Adobe XD", "Sketch", "InVision"],
  ),
];
