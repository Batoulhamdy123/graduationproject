import 'package:flutter/material.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/InsightModel.dart';

class HomeInsightCard extends StatelessWidget {
  final InsightModel insight;
  final double cardWidth;

  const HomeInsightCard({
    Key? key,
    required this.insight,
    required this.cardWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ⚡ ارتفاع ثابت ومحكوم للكارد الكلي عشان يستوعب الصورة فوق والكلام تحتها براحته
    const double cardHeight = 175.0;

    return Container(
      width: cardWidth, // العرض المحسوب بره عشان يظهر كارد وربع
      height: cardHeight,
      decoration: BoxDecoration(
        color: const Color(
            0xFFF4F9FA), // نفس الخلفية اللبني الفاتحة الرايقة اللي عندك
        borderRadius: BorderRadius.circular(12), // حواف دائرية ناعمة ومظبوطة
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias, // عشان الصورة تلتزم بالـ Radius المقصوص
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. الجزء العلوي: الصورة الكبيرة (البانر) بالعرض كامل
          SizedBox(
            height: 95, // ارتفاع محكوم للصورة تيكنيكال
            width: double.infinity,
            child: Image.asset(
              insight.bannerImage,
              fit: BoxFit.cover, // عشان تملى العرض بمرونة
            ),
          ),

          // 2. الجزء السفلي: النصوص وبيانات الكاتب عمودياً تحت الصورة
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // عنوان الـ Insight
                  Text(
                    insight.title,
                    maxLines: 1, // سطر واحد ملموم عشان المقاس الصغير
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                      fontFamily: 'Cairo',
                    ),
                  ),

                  const Spacer(), // بيزق الكاتب تحت خالص بشكل منسق هندسياً

                  // بيانات الكاتب (الصورة الدائرية والاسم)
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 9,
                        backgroundImage: AssetImage(insight.authorImage),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          insight.authorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
