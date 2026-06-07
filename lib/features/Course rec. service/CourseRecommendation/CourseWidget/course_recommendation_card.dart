import 'package:flutter/material.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseRecommendation/CourseWidget/CourseRecModel.dart';
// 🌟 استدعاء شاشة التفاصيل (تأكدي من صحة المسار حسب فولدرات مشروعك)
import 'package:graduationproject/features/Course%20rec.%20service/CourseDetail/CourseDetailScreen.dart';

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
    // 🌟 تغليف الكارد بـ InkWell أو GestureDetector عشان يستقبل الضغط
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled:
              true, // مهم جداً عشان الـ DraggableScrollableSheet تشتغل صح جوه التفاصيل
          backgroundColor: Colors
              .transparent, // لإخفاء الخلفية الافتراضية وظهور حواف الشيت المدورة
          builder: (context) {
            // 🚀 فتح شاشة التفاصيل وتمرير بيانات الكارد الحالي ليها ديناميكياً
            return CourseDetailScreen(courseRec: course);
          },
        );
      },
      borderRadius:
          BorderRadius.circular(16), // عشان تأثير الضغطة يكون متناسق مع الحواف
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
