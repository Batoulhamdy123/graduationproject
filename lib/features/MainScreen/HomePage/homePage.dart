import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/CareerChartCard.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/CareerHeader.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/CareerInsightsSection.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/DiscoverTopPicksBanner.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/custom_bottom_nav.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/RCoursesWidget.dart';
import 'package:graduationproject/features/MainScreen/HomePage/Widgets/top_jobs_section.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/CareerInsightsScreens.dart';
import 'package:graduationproject/features/Remaining%20services/Career_path_Service/CareerPathScreen.dart';

class CareerHomePage extends StatelessWidget {
  const CareerHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          const CareerHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Your Career Path',
                        style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E1E1E)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CareerPathScreen()),
                          );
                        },
                        child: const Text(
                          'View Details',
                          style: TextStyle(
                              color: Color(0xFF53B1C7),
                              fontWeight: FontWeight.w600,
                              fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const CareerChartCard(),
                  const SizedBox(height: 25),
                  const TopJobsSection(),
                  const SizedBox(height: 25),
                  const RecommendedCoursesWidget(),
                  const SizedBox(height: 25),
                  const DiscoverTopPicksBanner(),
                  const SizedBox(height: 25),
                  const CareerInsightsSection(),
                ],
              ),
            ),
          ),
        ],
      ),
      // 2. استدعاء الـ Widget الجديد هنا مباشرة
      // bottomNavigationBar: const CustomBottomNav(),
      // floatingActionButton: Container(
      //   width: 62, // حجم الزرار الدائري
      //   height: 62,
      //   margin: const EdgeInsets.only(
      //       bottom: 10), // رفعه حاجة بسيطة عن الـ Nav bar عشان يبقى مريح للعين
      //   child: FloatingActionButton(
      //     onPressed: () {
      //       // الانتقال لصفحة الشات بوت عند الضغط
      //       // Navigator.push(
      //       //   context,
      //       //   MaterialPageRoute(builder: (context) => const ChatBotPage()), // استبدليها باسم كلاس شاشة الشات بتاعتك
      //       // );
      //     },
      //     backgroundColor:
      //         Colors.transparent, // عشان يبان خلفية الصورة الدائرية بالظبط
      //     elevation: 4, // الظل الخفيف اللي ورا الروبوت
      //     shape: const CircleBorder(), // للتأكيد أنه دائري تماماً
      //     child: ClipOval(
      //       child: Image.asset(
      //         'assets/images/ChatBotZaki.png', // 3. حطي صورة الروبوت المدورة هنا
      //         fit: BoxFit.cover,
      //         errorBuilder: (context, error, stackTrace) => const CircleAvatar(
      //           backgroundColor: Color(0xFF53B1C7),
      //           child: Icon(Icons.android, color: Colors.white, size: 30),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}
