import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Model&Data/CourseData/CourseCard.dart';
import 'package:graduationproject/features/Model&Data/CourseData/CourseModel.dart';

import 'package:graduationproject/features/MainScreen/customMainAppbar.dart';
// لا تنسي عمل import للـ AppBar والـ Card المقترح بناءً على مسارات مشروعك:
// import 'custom_home_app_bar.dart';
// import 'recommended_course_card.dart';

class RecommendedCourses extends StatelessWidget {
  const RecommendedCourses({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    final double itemWidth = (screenWidth - 40 - 16) / 2;

    const double itemHeight = 240;
    final double currentAspectRatio = itemWidth / itemHeight;

    return CustomScaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: const CustomAuthAppBar(
        title: 'Recommended Courses',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: SafeArea(
        top: false, // لأن الـ AppBar مأخذ مساحته المريحة بالفعل
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: 8, // عدد الكورسات المتاحة في السكرين
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // كارتين جنب بعض في كل صف
              crossAxisSpacing: 16, // المسافة الأفقية بين الكارتين
              mainAxisSpacing: 16, // المسافة الرأسية بين الصفوف
              childAspectRatio: 1, // النسبة الذهبية لمنع الـ Overflow
            ),
            itemBuilder: (context, index) {
              // 3. هنا بنستدعي كارت الـ Recommended Course اللي عملتيه في الهوم
              // وسيقوم الـ GridView بتشكيله قطعتين متجاورتين تلقائيًا
              return CourseCard(
                course: CourseModel.recommendedCourses[index],
              );
            },
          ),
        ),
      ),
    );
  }
}
