import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseRecommendation/CourseWidget/CourseRecModel.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseRecommendation/CourseWidget/course_recommendation_card.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart';
import 'package:graduationproject/features/CustomScafold.dart';

class CourseRecommendationScreen extends StatelessWidget {
  const CourseRecommendationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // البيانات المؤقتة المستدعاة المحاكية للـ API
    const int recommendedCourses = 3;
    const int skillsCovered = 5;
    const String nextCourseTitle = "Advanced Prototyping";

    // 🧠 تقسيم الداتا الكلية تلقائياً (العناصر الزوجية للشمال، والعناصر الفردية لليمين)
    final List<CourseRecModel> leftColumnData = [];
    final List<CourseRecModel> rightColumnData = [];

    for (int i = 0; i < dummyCourseRecommendations.length; i++) {
      if (i % 2 == 0) {
        leftColumnData.add(dummyCourseRecommendations[i]);
      } else {
        rightColumnData.add(dummyCourseRecommendations[i]);
      }
    }

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Course Recommendation',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1️⃣ الـ Banner العلوي المظبوط بنفس تكتيك الـ CV Overview بالملي
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFF53B1C7),
              child: Row(
                children: [
                  Expanded(
                    flex: 55,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Recommended Learning',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Recommended Courses: $recommendedCourses',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              fontFamily: 'Cairo',
                            ),
                          ),
                          Text(
                            'Skills Covered: $skillsCovered',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              fontFamily: 'Cairo',
                            ),
                          ),
                          Text(
                            'Next Course: "$nextCourseTitle"',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              fontFamily: 'Cairo',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 45,
                    child: ClipPath(
                      clipper: BannerImageClipper(),
                      child: Transform.flip(
                        flipX: true,
                        child: Image.asset(
                          'assets/images/recommendedservices.png',
                          fit: BoxFit.cover,
                          height: double.infinity,
                          width: double.infinity,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(
                      0xFFF9F9F9), // رمادي خفيف جداً للحقل عشان يظهر على الخلفية البيضاء
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    hintText: "Search",
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                    // أيقونة السيرش على الشمال
                    prefixIcon: ImageIcon(
                        AssetImage("assets/images/Search Icon.png"),
                        color: Colors.grey,
                        size: 20),
                    // أيقونة الفلتر كصورة داخل الـ TextField على اليمين خالص (suffixIcon)
                    suffixIcon: GestureDetector(
                      onTap: () {},
                      child: Container(
                        margin:
                            const EdgeInsets.all(1), // تظبيط مكانها جوه الفيلد
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          // color: const Color(0xFF53B1C7).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding:
                            const EdgeInsets.all(8), // تظبيط حجم الصورة جوا
                        child: Image.asset(
                          'assets/images/filterRecom&Job.png', // حطي صورة الفلتر هنا
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 13), // تظبيط محاذاة النص داخلياً
                  ),
                ),
              ),
            ),

            // 3️⃣ الـ Grid المتناوبة اللانهائية (تستقبل أي عدد من الكروت)
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // العمود الأيسر: (الكارد الأول طويل 195، التاني قصير 155، التالت طويل وهكذا...)
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: leftColumnData.length,
                        itemBuilder: (context, index) {
                          double currentHeight = (index % 2 == 0) ? 195 : 155;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14.0),
                            child: CourseRecommendationCard(
                              course: leftColumnData[index],
                              cardHeight: currentHeight,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 14),

                    // العمود الأيمن: (الكارد الأول قصير 155، التاني طويل 195، التالت قصير وهكذا...)
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: rightColumnData.length,
                        itemBuilder: (context, index) {
                          double currentHeight = (index % 2 == 0) ? 155 : 195;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14.0),
                            child: CourseRecommendationCard(
                              course: rightColumnData[index],
                              cardHeight: currentHeight,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
