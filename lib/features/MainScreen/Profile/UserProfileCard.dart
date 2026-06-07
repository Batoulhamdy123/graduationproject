import 'package:flutter/material.dart';

class UserProfileCard extends StatelessWidget {
  // معرفة المتغيرات عشان لو الداتا جاية من الـ API بعدين
  final String avatar;
  final String name;
  final String email;

  const UserProfileCard({
    Key? key,
    required this.avatar,
    required this.name,
    required this.email,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(
            0xFFEDF6F8), // الباك جراوند اللبني الهادية المطابقة للـ Figma
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFEDF6F8), // الحدود الخفيفة النظيفة
          //width: 1,
        ),
      ),
      child: Column(
        children: [
          // برواز الصورة الرمزية الدائرية
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(avatar),
            ),
          ),
          const SizedBox(height: 12),
          // اسم المستخدم
          Text(
            name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 4),
          // الإيميل
          Text(
            email,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
