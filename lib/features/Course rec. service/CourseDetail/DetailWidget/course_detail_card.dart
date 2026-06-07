import 'package:flutter/material.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseRecommendation/CourseWidget/CourseRecModel.dart';
import '../CourseDetailScreen.dart'; // استدعاء شاشة التفاصيل

class CourseRecommendationCard extends StatelessWidget {
  final CourseRecModel course;
  final double cardHeight;

  const CourseRecommendationCard({
    Key? key,
    required this.course,
    required this.cardHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 🚀 فتح شاشة التفاصيل كـ BottomSheet سحري مرن وقابل للسحب
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent, // عشان الحواف المدورة تبان صَح
          builder: (context) {
            return CourseDetailScreen(courseRec: course);
          },
        );
      },
      child: Container(
        height: cardHeight,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Color(int.parse(course.backgroundColor)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(0.04), width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              course.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
                fontFamily: 'Cairo',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              course.subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
                fontFamily: 'Cairo',
                height: 1.3,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Center(
              child: Image.asset(
                course.imagePath,
                height: cardHeight * 0.42,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
