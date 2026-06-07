class SkillTaskModel {
  final String id;
  final String title;
  bool isCompleted; // متغير لتحديد حالة الـ Checkbox (مفعّل أو لأ)

  SkillTaskModel({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });
}

// 📑 لستة المهارات المؤقتة المأخوذة من سكرين شوت التصميم بالظبط
List<SkillTaskModel> dummySkills = [
  SkillTaskModel(
      id: "1", title: "Advanced UX problem-solving", isCompleted: true),
  SkillTaskModel(
      id: "2", title: "End-to-end product design", isCompleted: true),
  SkillTaskModel(
      id: "3", title: "Stakeholder communication", isCompleted: true),
  SkillTaskModel(
      id: "4", title: "UX strategy & decision-making", isCompleted: true),
  SkillTaskModel(id: "5", title: "High-impact case studies", isCompleted: true),
  SkillTaskModel(
      id: "6", title: "Owning complex product features", isCompleted: false),
  SkillTaskModel(
      id: "7",
      title: "Leading design decisions across teams",
      isCompleted: false),
  SkillTaskModel(
      id: "8",
      title: "Translating business goals into UX solutions",
      isCompleted: false),
  SkillTaskModel(
      id: "9",
      title: "Managing design trade-offs and constraints",
      isCompleted: false),
  SkillTaskModel(
      id: "10", title: "Driving UX quality standards", isCompleted: false),
  SkillTaskModel(
      id: "11", title: "Influencing product roadmap", isCompleted: false),
  SkillTaskModel(
      id: "12",
      title: "Validating designs with real user data",
      isCompleted: false),
];
