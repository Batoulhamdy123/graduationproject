class CourseDetailModel {
  final String title;
  final String imagePath;
  final double rating;
  final String description;
  final String timeAgo;
  final int videoCount;
  final String durationHours;
  final String views;
  final String instructorName;
  final String instructorImagePath;
  final List<CourseLessonModel> lessons;

  CourseDetailModel({
    required this.title,
    required this.imagePath,
    required this.rating,
    required this.description,
    required this.timeAgo,
    required this.videoCount,
    required this.durationHours,
    required this.views,
    required this.instructorName,
    required this.instructorImagePath,
    required this.lessons,
  });
}

class CourseLessonModel {
  final String id;
  final String title;
  final String duration;
  final double rating;
  final String thumbnailPath;
  final double progress; // من 0.0 لـ 1.0 لخط المشاهدة الأزرق

  CourseLessonModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.rating,
    required this.thumbnailPath,
    required this.progress,
  });
}

// 📌 داتا مؤقتة محاكية للـ API بالظبط لتجربة الشاشة (Figma كمثال)
final CourseDetailModel dummyFigmaDetails = CourseDetailModel(
  title: 'Figma',
  imagePath: 'assets/Icons/figmaImage.png', // حطي لوجو فيجما الكبير هنا
  rating: 4.9,
  description: 'Learn to design and prototype interfaces efficiently in Figma',
  timeAgo: '1 month ago',
  videoCount: 20,
  durationHours: '90 hr',
  views: '1.5k views',
  instructorName: 'Shrouk Tarek',
  instructorImagePath: 'assets/images/instructor.png', // صورة المدربة
  lessons: [
    CourseLessonModel(
      id: '00',
      title: 'Intro to figma',
      duration: '15 min',
      rating: 4.9,
      thumbnailPath: 'assets/Icons/figmaImage.png',
      progress: 0.4, // مخلص جزء منه فيظهر الخط الأزرق
    ),
    CourseLessonModel(
      id: '01',
      title: 'Basics & Core tools',
      duration: '22 min',
      rating: 4.8,
      thumbnailPath: 'assets/Icons/figmaImage.png',
      progress: 0.0, // مشافوش خالص فيظهر الخط رمادي فاضي
    ),
    CourseLessonModel(
      id: '02',
      title: 'Auto Layout',
      duration: '12 min',
      rating: 4.9,
      thumbnailPath: 'assets/Icons/figmaImage.png',
      progress: 0.0,
    ),
    CourseLessonModel(
      id: '03',
      title: 'Component & Design...',
      duration: '30 min',
      rating: 4.7,
      thumbnailPath: 'assets/Icons/figmaImage.png',
      progress: 0.0,
    ),
  ],
);
