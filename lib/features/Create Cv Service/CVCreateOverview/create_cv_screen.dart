import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart'; // تأكدي من مسار الـ AppBar عندك
import 'package:graduationproject/features/Create%20Cv%20Service/AboutCreateCV/about_me_screen.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/AddMoreCreateCV/add_more_screen_factory.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/CVCategoryCard.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CertifiacteCreateCV/certificates_screen_factory.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/LanguageCreateCV/widgetsLanguages/languages_screen_factory.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/CvScreensFactory.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/SkillCreateCV/SkillWidget/skills_screens_factory.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/personal_details/personal_details_screen.dart';
import 'package:graduationproject/features/CustomScafold.dart';

class CreateCVScreen extends StatelessWidget {
  const CreateCVScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 💡 المتغيرات دي جاهزة للـ API عشان لما تحبي تربطيها مباشرة
    final String completedSections = "3/5";
    final int errorsCount = 3;
    final bool isExportReady = false;

    return CustomScaffold(
      backgroundColor: Colors.white, // الباك جراوند بيضاء بالكامل
      appBar: const CustomAuthAppBar(
        title: 'Create CV',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 130,
                width: double.infinity,
                color: const Color(
                    0xFF53B1C7), // الخلفية اللبني الصريحة المعتمدة اللي بتغطي الشاشة
                child: Row(
                  children: [
                    // 1️⃣ الجزء الشمال: مساحة النصوص (مستحيل تتداخل مع اللاب توب)
                    Expanded(
                      flex: 55, // واخد مساحة 55% من العرض الكلي
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'CV Overview',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'completed: $completedSections Sections',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            Text(
                              'Errors found: $errorsCount',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            Text(
                              'Export ready: ${isExportReady ? "Yes" : "No"}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // 2️⃣ الجزء اليمين: الصورة مقصوصة بالـ Clipper ومقلوبة أفقياً تبص شمال
                    Expanded(
                      flex:
                          45, // واخد مساحة 45% من العرض الكلي ليطابق أبعاد التصميم
                      child: ClipPath(
                        clipper:
                            BannerImageClipper(), // الـ Clipper السحري اللي عدلناه فوق لقص حافة الصورة
                        child: Transform.flip(
                          flipX:
                              true, // يقلب الصورة أفقياً عشان اللاب توب يجي على اليمين تماماً
                          child: Image.asset(
                            'assets/images/CreateCVServices.png',
                            fit: BoxFit.cover,
                            height: double.infinity,
                            width: double.infinity,
                            alignment: Alignment
                                .centerLeft, // لضمان ثبات زاوية اللاب توب والورقة داخل الكادر
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 2️⃣ الـ Body مقسم لـ 2 Columns (GridView)
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2, // عمودين قصاد بعض بالظبط
                  crossAxisSpacing: 16, // المسافة الأفقية بين الكروت
                  mainAxisSpacing: 16, // المسافة الرأسية بين الكروت
                  padding: const EdgeInsets.fromLTRB(16, 20, 16,
                      100), // مساحة إضافية تحت عشان الزرار متغطيش على الكروت
                  physics: const BouncingScrollPhysics(),
                  children: [
                    CVCategoryCard(
                      title: 'Personal Details',
                      imagePath:
                          'assets/Icons/Personal DetailCvCreate.png', // حطي مسارات الصور الصح عندك
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PersonalDetailsScreen(),
                          ),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'About',
                      imagePath: 'assets/Icons/AboutCVCreate.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutMeScreen(),
                          ),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Professional Experience',
                      imagePath:
                          'assets/Icons/ProfessionalExperienceCVCreate.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CvScreensFactory
                                  .buildProfessionalExperienceScreen()),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Education',
                      imagePath: 'assets/Icons/EducationCVCreate.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CvScreensFactory.buildEducationScreen(),
                          ),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Projects',
                      imagePath: 'assets/Icons/ProjectsCVCreate.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CvScreensFactory.buildProjectsScreen(),
                          ),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Courses',
                      imagePath: 'assets/Icons/CoursesCVCreate.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CvScreensFactory.buildCoursesScreen(),
                          ),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Skills',
                      imagePath: 'assets/Icons/SkillsCreatCV.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const SkillsScreenFactory()),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Certificates',
                      imagePath: 'assets/Icons/CertificatesCreateCV.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CertificatesScreenFactory()),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Languages',
                      imagePath: 'assets/Icons/LanguagesCreateCV.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const LanguagesScreenFactory(),
                          ),
                        );
                      },
                    ),
                    CVCategoryCard(
                      title: 'Add More',
                      imagePath: 'assets/Icons/Add MoreCreateCV.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const AddMoreScreenFactory()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFF53B1C7), // اللون اللبني المعتمد
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Download CV',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
