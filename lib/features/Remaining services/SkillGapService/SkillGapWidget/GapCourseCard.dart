import 'package:flutter/material.dart';
import 'SkillGapModel.dart';

class GapCourseCard extends StatelessWidget {
  final GapCourseModel gapCourse;
  final VoidCallback onStartTap;

  const GapCourseCard({
    Key? key,
    required this.gapCourse,
    required this.onStartTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16), // مسافة بين الكروت
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF2F2F3), // لون الخلفية الرمادي الخفيف جداً للكروت
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // النصوص على الشمال
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gapCourse.skillTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                    fontFamily: 'Cairo',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  gapCourse.recommendedCourse,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),
          // زرار Start Now على اليمين
          ElevatedButton(
            onPressed: onStartTap,
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  const Color(0xFF53B1C7), // لون المشروع اللبني المعتمد
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              'Start Now',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
