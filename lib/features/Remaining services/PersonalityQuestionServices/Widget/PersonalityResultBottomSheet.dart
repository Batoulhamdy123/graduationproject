import 'package:flutter/material.dart';

class PersonalityResultBottomSheet extends StatelessWidget {
  const PersonalityResultBottomSheet({super.key});

  // ميثود ستاتيك جاهزة للاستدعاء مباشرة من أي مكان في التطبيق
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled:
          true, // عشان نتحكم في الارتفاع براحتنا ويقاوم الـ Overflow
      backgroundColor: Colors.transparent, // عشان الحواف الدائرية تبان صح
      builder: (context) => const PersonalityResultBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      //clipBehavior: ClipBehavior.none, // عشان نخرج نص البوت (الروبوت) برا الكارد لفوق
      children: [
        // 1️⃣ جسم الـ Bottom Sheet الرئيسي
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(
                  32), // حواف علوية دائرية واضحة نفس الديزاين بالظبط
              topRight: Radius.circular(32),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize
                .min, // بياخد مساحة المحتوى بالظبط عشان ميعملش مساحات فاضية
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // المشرط العلوي الصغير للـ Bottom Sheet (Drag Handle)
              Center(
                child: Container(
                  width: 50,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ⚡ Personality Type Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Text('⚡ ', style: TextStyle(fontSize: 20)),
                      Text(
                        'Personality Type: ENTP',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Colors.black),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // تفاصيل الـ ENTP المقسمة على عمودين بالتساوي 50% لكل اتجاه
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildBulletItem('E – Extraverted'),
                          _buildBulletItem('N – Intuitive'),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildBulletItem('T – Thinking'),
                          _buildBulletItem('P – Perceiving'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 💪 Top Strengths Section
              _buildSectionHeader('💪 Top Strengths :'),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBulletItem('Creative Problem Solving'),
                        _buildBulletItem('Ideation & Brainstorming'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBulletItem('Puasive Communication'),
                        _buildBulletItem('Adaptability'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 💼 Suggested Career Paths Section
              _buildSectionHeader('💼 Suggested Career Paths :'),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBulletItem('UX Strategist'),
                        _buildBulletItem('Product Designer'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBulletItem('Innovation Consultant'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 📚 Recommended Courses Section
              _buildSectionHeader('📚 Recommended Courses :'),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBulletItem('Creative Problem Solving'),
                        _buildBulletItem('Rapid Prototyping'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBulletItem('Design Thinking'),
                        _buildBulletItem('Peasive Commu..'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 🔍 زر See more about my personality
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  side: BorderSide(color: Colors.grey.withOpacity(0.5)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'See more about my personality',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.grey, size: 18),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 👥 أزرار التحكم السفلية الموحدة (Share & Save)
              Row(
                children: [
                  // زر Share الأزرق العريض المريح للضغط
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.share_outlined,
                          color: Colors.white, size: 20),
                      label: const Text(
                        'Share',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff5cb2c6),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // زر Save المفرغ المظبوط هندسياً
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        side: const BorderSide(
                            color: Color(0xff5cb2c6), width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text(
                        'Save',
                        style: TextStyle(
                          color: Color(0xff5cb2c6),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ],
    );
  }

  // ويدجت مساعدة لعناوين السيكشنز
  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        fontFamily: 'Cairo',
      ),
    );
  }

  // ويدجت مساعدة لبناء نقط الـ Bullet Points الرمادية بمرونة ومنع الـ Overflow
  Widget _buildBulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              overflow: TextOverflow
                  .ellipsis, // لقص النص الطويل بنقط عشان الشكل ميبوظش
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
