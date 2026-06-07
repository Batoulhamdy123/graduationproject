import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/ZakiChatBot/WelcomeZaki.dart';

class CustomScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;

  const CustomScaffold({
    Key? key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      body: body,
      // 🌟 الشات بوت متثبت هنا جوه الـ Scaffold الموحد بتاع الأبلكيشن
      floatingActionButton: Container(
        width: 62, // حجم الزرار الدائري
        height: 62,
        margin: const EdgeInsets.only(
            bottom: 10), // رفعه حاجة بسيطة عن الـ Nav bar عشان يبقى مريح للعين
        child: FloatingActionButton(
          onPressed: () {
            // الانتقال لصفحة الشات بوت عند الضغط
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      ZakiWelcomeScreen()), // استبدليها باسم كلاس شاشة الشات بتاعتك
            );
          },
          backgroundColor:
              Colors.transparent, // عشان يبان خلفية الصورة الدائرية بالظبط
          elevation: 4, // الظل الخفيف اللي ورا الروبوت
          shape: const CircleBorder(), // للتأكيد أنه دائري تماماً
          child: ClipOval(
            child: Image.asset(
              'assets/images/ChatBotZaki.png', // 3. حطي صورة الروبوت المدورة هنا
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const CircleAvatar(
                backgroundColor: Color(0xFF53B1C7),
                child: Icon(Icons.android, color: Colors.white, size: 30),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
