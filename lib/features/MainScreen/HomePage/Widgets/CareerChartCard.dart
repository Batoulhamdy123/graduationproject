import 'package:flutter/material.dart';

class CareerChartCard extends StatelessWidget {
  const CareerChartCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final levels = ['Lead', 'Senior', 'Junior', 'Fresh'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];

    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF53B1C7).withOpacity(0.5),
            const Color(0xFF53B1C7).withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // خط مستويات الخبرة الرأسي (تعديل الـ MainAxisAlignment هنا)
          Column(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween, // الكلمة الصح هنا
            crossAxisAlignment: CrossAxisAlignment.start,
            children: levels
                .map((level) => Text(
                      level,
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12),
                    ))
                .toList(),
          ),
          const SizedBox(width: 10),
          // منطقة الصورة والشهور
          Expanded(
            child: Column(
              children: [
                // استبدال الـ CustomPainter بالصورة المقصوصة مباشرة
                Expanded(
                  child: Image.asset(
                    'assets/images/career_chart_line.png', // حطي مسار الصورة المقصوصة هنا
                    width: double.infinity,
                    fit: BoxFit.contain, // عشان تملى المكان وتحافظ على أبعادها
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child:
                          Icon(Icons.show_chart, color: Colors.white, size: 40),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // خط الشهور الأفقي (تعديل الـ MainAxisAlignment هنا كمان)
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween, // الكلمة الصح هنا
                  children: months
                      .map((month) => Text(
                            month,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
