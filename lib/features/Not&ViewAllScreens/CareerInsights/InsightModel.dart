class InsightModel {
  final String id;
  final String bannerImage;
  final String title;
  final String authorName;
  final String authorImage;
  bool isSaved;

  InsightModel({
    required this.id,
    required this.bannerImage,
    required this.title,
    required this.authorName,
    required this.authorImage,
    this.isSaved = false,
  });

  // الداتا المؤقتة المطابقة للصورة بالملي لشاشتك
  static List<InsightModel> dummyInsights = [
    InsightModel(
      id: '1',
      bannerImage: 'assets/images/careerInsights.png', // حطي صوره البانر هنا
      title: 'Best AI tools for UI/UX',
      authorName: 'Kariem Mohamed',
      authorImage: 'assets/images/profilePhoto.png', // صوره كريم
      isSaved: true,
    ),
    InsightModel(
      id: '2',
      bannerImage: 'assets/images/careerInsights.png',
      title: '5 Tips for UI/UX Designers',
      authorName: 'Radwa Sayed',
      authorImage: 'assets/images/profilePhoto.png',
      isSaved: false,
    ),
    InsightModel(
      id: '3',
      bannerImage: 'assets/images/careerInsights.png',
      title: 'Essential Skills Required For UI Designers',
      authorName: 'Ahmed Reda',
      authorImage: 'assets/images/profilePhoto.png',
      isSaved: false,
    ),
    InsightModel(
      id: '4',
      bannerImage: 'assets/images/careerInsights.png',
      title: 'Portfolio Do’s & Don’ts',
      authorName: 'Mariem Hany',
      authorImage: 'assets/images/profilePhoto.png',
      isSaved: false,
    ),
  ];
}
