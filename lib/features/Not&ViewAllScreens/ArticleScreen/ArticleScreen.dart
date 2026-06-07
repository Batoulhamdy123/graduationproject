import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/ArticleScreen/ArticleModel.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/InsightModel.dart';

class ArticleDetailsScreen extends StatelessWidget {
  // بنستقبل الـ Model هنا عشان نكون جاهزين للـ API
  final ArticleModel article = ArticleModel.dummyArticle;
  final InsightModel insight;

  ArticleDetailsScreen({Key? key, required this.insight}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAuthAppBar(
        title: 'Article',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2. البانر العلوي ومدمج فوقه الأزرار (Share & More) بشكل عائم
            Stack(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0.1, vertical: 0),
                  child: Container(
                    height: 147,
                    width: double
                        .infinity, // المقاس الهندسي المثالي لارتفاع البانر في شاشتك
                    child: Image.asset(
                      article.bannerImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // أزرار التحكم العائمة فوق الصورة يمين
                Positioned(
                  top: 12,
                  right: 16,
                  child: Row(
                    children: [
                      _buildFloatingActionButton(Icons.share_outlined, () {}),
                      const SizedBox(width: 10),
                      _buildFloatingActionButton(Icons.more_vert, () {}),
                    ],
                  ),
                ),
              ],
            ),

            // 3. محتوى المقال الداخلي بالمسافات الدقيقة
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // عنوان المقال العريض
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // صف بيانات الكاتب والتاريخ
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage(article.authorImage),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        article.authorName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E1E1E),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        article.date,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF62686A),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // النص التمهيدي للمقال (Introduction)
                  Text(
                    article.introduction,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold, // خط سميك وواضح نفس الصورة
                      color: Color(0xFF1E1E1E),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. عرض الـ Bullet Points ديناميكياً
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: article.bulletPoints.length,
                    itemBuilder: (context, index) {
                      final point = article.bulletPoints[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // نقطة الـ Bullet النظيفة
                            const Text(
                              '•  ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            // دمج الكلمة الأولى العريضة مع باقي النص
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontSize: 15,
                                    height: 1.4,
                                    color: Color(0xFF1E1E1E),
                                    fontFamily:
                                        'Urbanist', // عشن يطابق لغة الأبلكيشن
                                  ),
                                  children: [
                                    TextSpan(
                                      text: point['title'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(
                                      text: point['body'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(
                      height: 60), // مساحة مريحة في الآخر عشان الـ Scroll
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ميثود مساعدة لبناء الأزرار الشفافة العائمة فوق البانر بالملي
  Widget _buildFloatingActionButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color.fromARGB(
              255, 217, 215, 215), // تأثير الشفافية الرايق اللي في الصورة
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.black,
          size: 20,
        ),
      ),
    );
  }
}
