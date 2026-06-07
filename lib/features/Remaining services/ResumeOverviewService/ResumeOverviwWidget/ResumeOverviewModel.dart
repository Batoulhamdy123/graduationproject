// موديل بيانات البانر العلوي
class ResumeStatusModel {
  final int resumeScore;
  final int sectionsComplete;
  final int totalSections;
  final int actionNeededCount;

  ResumeStatusModel({
    required this.resumeScore,
    required this.sectionsComplete,
    required this.totalSections,
    required this.actionNeededCount,
  });
}

// موديل المشاكل والنصائح الخاصة بكل قسم
class ResumeIssueModel {
  final int id;
  final String title;
  final List<String> tips;

  ResumeIssueModel({
    required this.id,
    required this.title,
    required this.tips,
  });
}

// 📑 البيانات المؤقتة المطابقة للصورة "image_8fdf27.png" بالملي
ResumeStatusModel dummyResumeStatus = ResumeStatusModel(
  resumeScore: 78,
  sectionsComplete: 6,
  totalSections: 8,
  actionNeededCount: 3,
);

List<ResumeIssueModel> dummyResumeIssues = [
  ResumeIssueModel(
    id: 1,
    title: "Missing Portfolio Link",
    tips: [
      "Add a link to your portfolio or case studies",
      "Upload sample projects or attach a PDF portfolio.",
    ],
  ),
  ResumeIssueModel(
    id: 2,
    title: "Incomplete Skills Section",
    tips: [
      "List all relevant UI/UX skills with proficiency levels.",
      "Include tools and software expertise (Figma, Adobe XD, etc).",
    ],
  ),
  ResumeIssueModel(
    id: 3,
    title: "Experience Gaps",
    tips: [
      "Add detailed responsibilities for each past role.",
      "Include measurable achievements or key projects.",
    ],
  ),
];
