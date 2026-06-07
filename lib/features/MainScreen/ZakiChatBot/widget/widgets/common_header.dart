import 'package:flutter/material.dart';

// 1. الـ AppBar الموحد
PreferredSizeWidget buildCommonAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: const Color(0xfff5fafd),
    elevation: 0,
    leading: IconButton(
      icon:
          const Icon(Icons.arrow_back_ios_new, color: Colors.black87, size: 20),
      onPressed: () => Navigator.pop(context),
    ),
    title: const Text(
      'Ask Zaki !',
      style: TextStyle(
          color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 20),
    ),
  );
}

// 2. قسم الروبوت والترحيب المتكرر
class CommonHeader extends StatelessWidget {
  const CommonHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Center(
          child: SizedBox(
            height: 180, // تم تصغيره قليلاً ليتناسب مع شاشة الشات
            child: Image.asset('assets/images/zakiChatImage.png',
                fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'Hi Mariam!',
          style: TextStyle(
              color: Colors.grey, fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 5),
        const Text(
          'How can I help you today?',
          style: TextStyle(
              color: Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
