import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart'; // الـ AppBar الجاهز بتاعك
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart'; // الكلايبر المعتمد
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Remaining%20services/SkillGapService/SkillGapWidget/GapCourseCard.dart';
import 'package:graduationproject/features/Remaining%20services/SkillGapService/SkillGapWidget/SkillGapModel.dart';

class SkillGapAnalysisScreen extends StatelessWidget {
  const SkillGapAnalysisScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 🌐 متغيرات البانر العلوي القادمة من الـ API (مؤقتة حالياً)
    const String currentLevel = "Mid-Level";
    const String nextLevel = "Senior";
    const int gapsDetected = 2;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Skill Gap Analysis',
        actionImagePath: "assets/images/Search Icon.png", // أيقونة البحث
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1️⃣ الـ Banner العلوي المتغير المعتمد في كل الصفحات
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFF53B1C7),
              child: Row(
                children: [
                  // جزء النصوص والبيانات المتغيرة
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
                            'Skill Gap Overview',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          const SizedBox(height: 6),
                          RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white70),
                              children: [
                                TextSpan(text: 'Current Level: '),
                                TextSpan(
                                    text: currentLevel,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white70),
                              children: [
                                TextSpan(text: 'Next Level: '),
                                TextSpan(
                                    text: nextLevel,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          const Text(
                            'Gaps Detected: $gapsDetected',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // جزء الصورة المقصوصة بالكلايبر ومقلوبة
                  Expanded(
                    flex: 45,
                    child: ClipPath(
                      clipper: BannerImageClipper(),
                      child: Transform.flip(
                        flipX: true,
                        child: Image.asset(
                          'assets/images/SkillGapServices.png', // حطي مسار الصورة التعبيرية للتحليلات هنا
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

            // لستة العناصر قابلة للتمرير بالكامل (باقي أجزاء الصفحة)
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                children: [
                  // 2️⃣ سيكشن التوب جابس (Top Gaps Container)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.black.withOpacity(0.05)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Top Gaps',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 14),
                        // عرض كروت الكورسات المقترحة بناءً على لستة الموديل
                        ...dummyGapCourses.map((gapCourse) {
                          return GapCourseCard(
                            gapCourse: gapCourse,
                            onStartTap: () {
                              // أكشن عند الضغط على الكورس
                            },
                          );
                        }).toList(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 3️⃣ سيكشن المهارات الأساسية ونسبها (Main Skill Container)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(
                          0xFFEDF6F8), // خلفية رمادية خفيفة جداً ومريحة للعين
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Main Skill',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 16),
                        // بناء الـ Progress Indicators للمهارات بشكل ديناميكي من الموديل
                        ...dummyMainSkills.map((skill) {
                          return Padding(
                            padding: const EdgeInsets.only(
                                bottom: 12), // مسافة بين كل مهارة والتانية
                            child: Row(
                              children: [
                                // اسم المهارة على الشمال بعرض ثابت متناسق
                                SizedBox(
                                  width: 95,
                                  child: Text(
                                    skill.skillName,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF475569),
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Cairo',
                                    ),
                                  ),
                                ),
                                // نسبة 0% الثابتة
                                const Text(
                                  '0%',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                      fontFamily: 'Cairo'),
                                ),
                                const SizedBox(width: 6),
                                // الـ Progress Indicator المظبوط
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: LinearProgressIndicator(
                                      value: skill
                                          .percentage, // النسبة القادمة من الموديل
                                      minHeight: 7,
                                      backgroundColor: Colors.grey[200],
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                              Color(0xFF53B1C7)),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                // نسبة 100% الثابتة على اليمين خالص
                                const Text(
                                  '100%',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                      fontFamily: 'Cairo'),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
