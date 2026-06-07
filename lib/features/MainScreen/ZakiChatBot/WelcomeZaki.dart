import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/ZakiChatBot/AskZakiPage.dart';
// import 'chat_screen.dart'; // استوردى شاشة الشات الفعلي بتاعتك هنا

class ZakiWelcomeScreen extends StatelessWidget {
  const ZakiWelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // نفس اللون اللبني الجميل اللي في الخلفية بتاعتك بالظبط
      backgroundColor: const Color(0xFF5CB1C9),
      body: GestureDetector(
        // عند الضغط على الشاشة في أي مكان ينقل للشاشة اللي بعدها
        onTap: () {
          // هنا حطي اسم الكلاس بتاع شاشة الشات بتاعتك، مثلاً ChatScreen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AskZakiPage()),
          );

          // رسالة مؤقتة في الـ Console للتأكد من الضغط
          print("تم الضغط! انتقل لصفحة الشات الآن.");
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.transparent, // عشان يلقط الضغطة في الشاشة كلها
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // صورة الروبوت زكي كاملة
              Image.asset(
                'assets/images/zakiChatImage.png', // مسار صورة الروبوت كاملة عندك
                width: MediaQuery.of(context).size.width *
                    0.55, // حجم مناسب ومتناسق
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              // اسم الروبوت "Zaki!" تحت الصورة بنفس الشكل
              const Text(
                'Zaki!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
