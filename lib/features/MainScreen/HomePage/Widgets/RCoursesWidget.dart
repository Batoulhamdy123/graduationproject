import 'package:flutter/material.dart';
import 'package:graduationproject/features/Model&Data/CourseData/CourseCard.dart';
import 'package:graduationproject/features/Model&Data/CourseData/CourseModel.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/RecomendedCourses/RecomendedCourse.dart';

class RecommendedCoursesWidget extends StatelessWidget {
  const RecommendedCoursesWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // حساب العرض المظبوط لكورسين ونصف
    final cardWidth = (screenWidth - 40 - 20) / 2.5;

    final int maxItemsInHome = 3;
    final int displayCount =
        CourseModel.recommendedCourses.length > maxItemsInHome
            ? maxItemsInHome
            : CourseModel.recommendedCourses.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recommended Courses',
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
                      builder: (context) => const RecommendedCourses()),
                );
              },
              child: const Text(
                'View All',
                style: TextStyle(
                    color: Color(0xFF53B1C7),
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 170, // 👈 تصغير الارتفاع هنا هيجبر الكارد يلم الفراغ اللي تحت
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: displayCount,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                // 👈 بنخلي الكارد هنا جواه Column واخد تظبيط علوي عشان ميمطش
                child: Align(
                  alignment: Alignment.topCenter,
                  child: CourseCard(
                    course: CourseModel.recommendedCourses[index],
                    cardWidth: cardWidth,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
