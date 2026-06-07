import 'package:flutter/material.dart';

class CVCategoryCard extends StatelessWidget {
  final String title;
  final String imagePath; // لاستدعاء الأيقونات كصور كما طلبتِ
  final VoidCallback onTap;

  const CVCategoryCard({
    Key? key,
    required this.title,
    required this.imagePath,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(
              0xFFF4FAFC), // الخلفية البيضاء المائلة للزرقة الخفيفة جداً من التصميم
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF53B1C7)
                .withOpacity(0.15), // حواف خفيفة جداً تعطي شياكة للتصميم
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الأيقونة المرفوعة كـ Image Asset
            SizedBox(
              height: 48,
              width: 48,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.insert_drive_file_outlined,
                  size: 40,
                  color: Color(0xFF53B1C7),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // اسم القسم
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E1E1E),
                  fontFamily:
                      'Cairo', // متناسق مع الفونت العربي/الإنجليزي للأبلكيشن
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
