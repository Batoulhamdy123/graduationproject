class CourseRecModel {
  final String title;
  final String subtitle;
  final String imagePath;
  final String backgroundColor; // عشان نغير لون خلفية كل كارد زي التصميم

  CourseRecModel({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.backgroundColor,
  });
}

// 📑 اللستة المؤقتة الجاهزة للاستبدال بالـ API
List<CourseRecModel> dummyCourseRecommendations = [
  CourseRecModel(
    title: 'Figma',
    subtitle: 'Learn to design and prototype interfaces e...',
    imagePath: 'assets/Icons/figmaImage.png',
    backgroundColor: '0xFFE4F2F6', // اللون اللبني الهادي
  ),
  CourseRecModel(
    title: 'UI/UX basics',
    subtitle: 'Learn the basics of user experience design.',
    imagePath: 'assets/Icons/uiUxBasicImage.png',
    backgroundColor: '0xFFF6EDE4', // اللون البيج الهادي
  ),
  CourseRecModel(
    title: 'Design Systems',
    subtitle: 'Build consistent UI components and patt...',
    imagePath: 'assets/Icons/uiUxBasicImage.png',
    backgroundColor: '0xFFF6E4E8', // اللون الوردي الهادي
  ),
  CourseRecModel(
    title: 'Prototyping Basics',
    subtitle: 'Create interactive prototypes quickly.',
    imagePath: 'assets/Icons/uiUxBasicImage.png',
    backgroundColor: '0xFFECE4F6', // اللون الموف الهادي
  ),
  CourseRecModel(
    title: 'Figma',
    subtitle: 'Learn to design and prototype interfaces e...',
    imagePath: 'assets/Icons/figmaImage.png',
    backgroundColor: '0xFFE4F2F6', // اللون اللبني الهادي
  ),
  CourseRecModel(
    title: 'UI/UX basics',
    subtitle: 'Learn the basics of user experience design.',
    imagePath: 'assets/Icons/uiUxBasicImage.png',
    backgroundColor: '0xFFF6EDE4', // اللون البيج الهادي
  ),
  CourseRecModel(
    title: 'Design Systems',
    subtitle: 'Build consistent UI components and patt...',
    imagePath: 'assets/Icons/uiUxBasicImage.png',
    backgroundColor: '0xFFF6E4E8', // اللون الوردي الهادي
  ),
];
