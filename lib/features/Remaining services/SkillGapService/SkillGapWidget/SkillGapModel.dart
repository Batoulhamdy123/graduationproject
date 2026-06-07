// أولاً: موديل كروت الفجوات التعليمية الموصى بها
class GapCourseModel {
  final String id;
  final String skillTitle;
  final String recommendedCourse;

  GapCourseModel({
    required this.id,
    required this.skillTitle,
    required this.recommendedCourse,
  });
}

// ثانياً: موديل نسب المهارات الأساسية
class MainSkillProgressModel {
  final String skillName;
  final double percentage; // قيمة بين 0.0 و 1.0 لتمثيل الـ Progress

  MainSkillProgressModel({
    required this.skillName,
    required this.percentage,
  });
}

// 📑 الداتا المؤقتة المطابقة للسكرين شوت بالظبط لحد ما نربط بالـ API
List<GapCourseModel> dummyGapCourses = [
  GapCourseModel(
    id: "1",
    skillTitle: "Advanced Prototyping",
    recommendedCourse: "Recommended Course: Prototyping Basics",
  ),
  GapCourseModel(
    id: "2",
    skillTitle: "Interaction Design",
    recommendedCourse: "Recommended Course: Interaction Patterns",
  ),
  GapCourseModel(
    id: "3",
    skillTitle: "Design Systems",
    recommendedCourse: "Recommended Course: Design Systems",
  ),
];

List<MainSkillProgressModel> dummyMainSkills = [
  MainSkillProgressModel(skillName: "UX Research", percentage: 0.0),
  MainSkillProgressModel(
      skillName: "Wireframing", percentage: 0.12), // 12% تقريباً حسب الشكل
  MainSkillProgressModel(skillName: "Prototyping", percentage: 0.22),
  MainSkillProgressModel(skillName: "Visual Design", percentage: 0.45),
  MainSkillProgressModel(skillName: "User Flows", percentage: 0.70),
  MainSkillProgressModel(skillName: "Typography", percentage: 0.90),
];
