class CourseModel {
  final String title;
  final String subtitle;
  final String imagePath;
  final String lessonsCount;
  final String duration;
  final String rating;

  CourseModel({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.lessonsCount,
    required this.duration,
    required this.rating,
  });

  // ----------------------------------------------------
  // 1️⃣ داتا ثابتة مخصصة لصفحة الـ Learning (مختلفة في الأسماء والصور)
  // ----------------------------------------------------
  static List<CourseModel> learningCourses = [
    CourseModel(
      title: 'Modern UI',
      subtitle: 'UI fundamentals to create...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '80h 00min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UX Basics',
      subtitle: 'Learn core principles of...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '8 lessons',
      duration: '60h 30min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UX Foundations',
      subtitle: 'Understand the core of...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '73h 39min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UI Mastery',
      subtitle: 'Design clean and modern...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '50h 50min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UI Mastery',
      subtitle: 'Design clean and modern...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '50h 50min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UI Mastery',
      subtitle: 'Design clean and modern...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '50h 50min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UI Mastery',
      subtitle: 'Design clean and modern...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '50h 50min',
      rating: '4.9',
    ),
    CourseModel(
      title: 'UI Mastery',
      subtitle: 'Design clean and modern...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '12 lessons',
      duration: '50h 50min',
      rating: '4.9',
    ),
  ];

  // ----------------------------------------------------
  // 2️⃣ داتا ثابتة مخصصة لصفحة الـ Recommended Courses
  // ----------------------------------------------------
  static List<CourseModel> recommendedCourses = [
    CourseModel(
      title: 'Visual Design',
      subtitle: 'Visual elements and design...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '100h 20m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Smart User Flows',
      subtitle: 'Create smooth steps for...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '120h 00m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
    CourseModel(
      title: 'Career Growth',
      subtitle: 'Improve skills to reach...',
      imagePath: 'assets/images/modern_ui.png',
      lessonsCount: '18 lessons',
      duration: '60h 40m',
      rating: '4.8',
    ),
  ];
}
