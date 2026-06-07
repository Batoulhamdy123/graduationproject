import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart'; // الـ AppBar الجاهز
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart'; // الكلايبر المعتمد بالصفحات السابقة
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Remaining%20services/ResumeOverviewService/ResumeOverviwWidget/ResumeIssueCard.dart';
import 'package:graduationproject/features/Remaining%20services/ResumeOverviewService/ResumeOverviwWidget/ResumeOverviewModel.dart';

class ResumeOverviewScreen extends StatelessWidget {
  const ResumeOverviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Resume Overview',
        actionImagePath:
            "assets/images/Search Icon.png", // أيقونة البحث الفرعية بالـ Appbar
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1️⃣ الـ Banner العلوي لـ حالة السيرة الذاتية (Your Resume Status)
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFF53B1C7),
              child: Row(
                children: [
                  // نصوص وبيانات السيرة الذاتية المستخرجة من الموديل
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
                            'Your Resume Status',
                            style: TextStyle(
                              fontSize: 18,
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
                                const TextSpan(text: 'Resume Score: '),
                                TextSpan(
                                    text: '${dummyResumeStatus.resumeScore}%',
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
                                const TextSpan(text: 'Sections Complete: '),
                                TextSpan(
                                    text:
                                        '${dummyResumeStatus.sectionsComplete}/${dummyResumeStatus.totalSections}',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Text(
                            'Action Needed: ${dummyResumeStatus.actionNeededCount}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // صورة البانر المقصوصة بنفس الأسلوب المعتمد
                  Expanded(
                    flex: 45,
                    child: ClipPath(
                      clipper: BannerImageClipper(),
                      child: Transform.flip(
                        flipX: true,
                        child: Image.asset(
                          'assets/Icons/ResumeReview.png', // مسار صورة فحص ومراجعة الـ CV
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

            // باقي عناصر الصفحة داخل قائمة قابلة للتمرير الانسيابي والآمن
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                children: [
                  // 2️⃣ مؤشر عدد المشاكل المكتشفة المستدير الحواف (3 issues Found)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.black.withOpacity(0.08)),
                    ),
                    child: Text(
                      '${dummyResumeStatus.actionNeededCount} issues Found',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF334155),
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 3️⃣ رندرة كروت الفجوات والمشاكل المطلوبة ديناميكياً بناءً على قائمة الموديل
                  ...dummyResumeIssues.map((issue) {
                    return ResumeIssueCard(
                      issue: issue,
                      onEditTap: () {
                        // الانتقال لصفحة تعديل القسم الخاص بالمشكلة داخل الـ CV
                      },
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
