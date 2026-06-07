import 'package:flutter/material.dart';
import 'card_image_clipper.dart'; // استيراد الـ Clipper اللي عملناه فوق

class ServiceCard extends StatelessWidget {
  final double screenWidth;
  final Color themeColor;
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onPressed;

  const ServiceCard({
    Key? key,
    required this.screenWidth,
    required this.themeColor,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth - 32,
      height: 135, // الارتفاع المثالي للكارد ليطابق الصورة تماماً
      decoration: BoxDecoration(
        color: const Color(
            0xFFF4FAFC), // الخلفية البيضاء المائلة للزرقة الخفيفة جداً زي السكرين
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
            color: themeColor.withOpacity(0.4),
            width: 1.2), // الحواف اللبني الخفيفة
      ),
      child: Row(
        children: [
          // الجزء الشمال: الصورة مقصوصة بشكل مائل/منحني دائري من اليمين كالمثلث تماماً
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
            child: SizedBox(
              // 🌟 زودنا النسبة لـ 52% عشان ندي مساحة للمنحنى المائل يظهر ومياكلش تفاصيل الصورة
              width: (screenWidth - 32) * 0.52,
              height: double.infinity,
              child: ClipPath(
                clipper: CardImageClipper(), // 👈 شيلنا الكومنت وشغلناه هنا
                child: Image.asset(
                  imagePath,
                  fit: BoxFit
                      .cover, // 👈 بيخلي الصورة تملى المساحة المقصوصة بانسيابية
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey.shade200,
                    child:
                        const Icon(Icons.image, color: Colors.grey, size: 35),
                  ),
                ),
              ),
            ),
          ),

          // الجزء اليمين: النصوص والـ Button
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 14, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان الرئيسي للكارد
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // الوصف الصغير (Subtitle)
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(), // بيزق الزرار تحت خالص تلقائياً
                  // الزرار (Start Now) بنفس الحجم واللون والخط
                  Align(
                    alignment: Alignment.bottomRight,
                    child: SizedBox(
                      height: 38,
                      width:
                          115, // العرض المظبوط للزرار عشان يطلع مستطيل متناسق
                      child: ElevatedButton(
                        onPressed: onPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                10), // تدويرة خفيفة للزرار
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Text(
                          'Start Now',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
