class ArticleModel {
  final String id;
  final String bannerImage;
  final String title;
  final String authorName;
  final String authorImage;
  final String date;
  final String introduction;
  final List<Map<String, String>> bulletPoints; // عشان نقط المقال بالتفصيل

  ArticleModel({
    required this.id,
    required this.bannerImage,
    required this.title,
    required this.authorName,
    required this.authorImage,
    required this.date,
    required this.introduction,
    required this.bulletPoints,
  });

  // الداتا المؤقتة المطابقة للصورة بالملي عشان التيست
  static ArticleModel dummyArticle = ArticleModel(
    id: '1',
    bannerImage:
        'assets/images/careerInsights.png', // صوره الموبايل والذكاء الاصطناعي
    title: 'Best AI tools for UI/UX',
    authorName: 'Ahmed Reda',
    authorImage: 'assets/images/ahmed.png',
    date: '2/12/2024',
    introduction:
        'AI is transforming the way designers work making research faster, ideas smarter, and workflows more efficient. Here are some of the best AI tools every UI/UX designer should try today:',
    bulletPoints: [
      {
        'title': 'Uizard: ',
        'body':
            'Quickly turn sketches and ideas into digital wireframes and prototypes with AI-powered generation.'
      },
      {
        'title': 'Galileo AI: ',
        'body':
            'Describe your concept in words and let the tool generate complete UI layouts instantly.'
      },
      {
        'title': 'Figma AI Features: ',
        'body':
            'Enhance your workflow with automatic component generation, content suggestions, and smart layout tools.'
      },
      {
        'title': 'Khroma: ',
        'body':
            'AI-powered color palette generator that learns your style and suggests color systems that fit your designs.'
      },
      {
        'title': 'UserTesting+ AI Insights: ',
        'body':
            'Analyze user feedback faster with AI summaries that highlight key user pain points and behaviors.'
      },
    ],
  );
}
