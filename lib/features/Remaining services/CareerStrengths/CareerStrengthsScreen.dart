import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart'; // الـ AppBar الجاهز بتاعك
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart'; // كليبر قص البانر المعتمد
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Remaining%20services/CareerStrengths/CareerStrengthsWidgets/CareerStrengthsModel.dart';
import 'package:graduationproject/features/Remaining%20services/CareerStrengths/CareerStrengthsWidgets/NeededSkillCard.dart';

class CareerStrengthsScreen extends StatelessWidget {
  const CareerStrengthsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Career Strengths Finder',
        actionImagePath:
            "assets/images/Search Icon.png", // أيقونة السيرش الجاهزة
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1️⃣ الـ Banner العلوي المتناسق لـ قراءة تفاصيل القوة المهنية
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
                          horizontal: 20.0, vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Your Career Strengths',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          const SizedBox(height: 6),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white70),
                              children: [
                                const TextSpan(text: 'Top Strengths: '),
                                TextSpan(
                                    text:
                                        '${dummyStrengthsBanner.topStrengths}',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white70),
                              children: [
                                const TextSpan(text: 'Strongest Area: '),
                                TextSpan(
                                    text: dummyStrengthsBanner.strongestArea,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white70),
                              children: [
                                const TextSpan(text: 'Strength Level: '),
                                TextSpan(
                                    text: dummyStrengthsBanner.strengthLevel,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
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
                          'assets/Icons/careerstrength.png', // حطي مسار صورتك التعبيرية للـ Strengths هنا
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

            // لستة العناصر القابلة للتمرير والـ Scroll بحرية تامة ومستعدة للزيادة
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                children: [
                  // 2️⃣ سيكشن التوب مهارات مطلوبة (Top 3 Most Needed Skills Container)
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
                          'Top 3 Most Needed Skills',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 14),
                        // رندرة الكروت التابعة للـ Needed Skills ديناميكياً
                        ...dummyNeededSkills.map((skill) {
                          return NeededSkillCard(skill: skill);
                        }).toList(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 3️⃣ سيكشن مهاراتك العليا (Your Top Abilities Container) بالخلفية اللبنية الهادئة والـ Grid
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B1C7).withOpacity(
                          0.06), // خلفية هادئة جداً متناسقة مع ألوان الكروت
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Top Abilities',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 14),
                        // بناء الـ Grid المنسق بالـ GridView لعرض كروت الـ Skills والـ Tools
                        GridView.builder(
                          shrinkWrap:
                              true, // يضمن عدم تعارض الـ GridView مع الـ ListView الأساسية
                          physics:
                              const NeverScrollableScrollPhysics(), // يجعل التحكم في السكرول تابعاً للأب الكبير
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount:
                                2, // كارتين في كل سطر بالظبط زي الصور المرفقة
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio:
                                0.82, // تظبيط النسبة الطولية للكارت لمنع قطع النصوص الداخيلة
                          ),
                          itemCount: dummyAbilities.length,
                          itemBuilder: (context, index) {
                            final ability = dummyAbilities[index];
                            return Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.black.withOpacity(0.03)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // سطر العنوان المكون من الـ Emoji واسم القسم
                                  Row(
                                    children: [
                                      Text(ability.icon,
                                          style: const TextStyle(fontSize: 14)),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          ability.title,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF1E293B),
                                            fontFamily: 'Cairo',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // رندرة عناصر النقاط (Bullet Points) داخل الكارد
                                  Expanded(
                                    child: ListView(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      children:
                                          ability.bulletPoints.map((point) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 2.0),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                '• ',
                                                style: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: 12),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  point,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFF475569),
                                                    height: 1.3,
                                                    fontFamily: 'Cairo',
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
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
