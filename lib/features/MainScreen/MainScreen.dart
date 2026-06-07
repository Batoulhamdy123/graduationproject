import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/HomePage/homePage.dart';
import 'package:graduationproject/features/MainScreen/JobsScreen/JobsScreen.dart';
import 'package:graduationproject/features/MainScreen/Profile/ProfileScreen.dart';
import 'package:graduationproject/features/MainScreen/ServicesScreen/ServicePage.dart';
import 'package:graduationproject/features/MainScreen/ZakiChatBot/WelcomeZaki.dart';
import 'package:graduationproject/features/MainScreen/learningScreen/learningScreen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0; // نفترض إن الـ Services هي رقم 1 في القائمة

  // لستة الصفحات اللي بتتنقلي بينها
  final List<Widget> _pages = [
    const CareerHomePage(),
    const ServicesScreen(),
    const LearningScreen(),
    const JobsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_currentIndex],

      // الـ Bottom Navigation Bar المخصص بتاعك
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF53B1C7),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: ImageIcon(
              AssetImage('assets/images/Home_icon.png'),
              size: 24,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage('assets/images/servicesIcon.png'),
              size: 24,
            ),
            label: 'Services',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage('assets/images/LearningIcon.png'),
              size: 24,
            ),
            label: 'Learning',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage('assets/images/JobsIcon.png'),
              size: 24,
            ),
            label: 'Jobs',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage('assets/images/ProfileIcon.png'),
              size: 24,
            ),
            label: 'Profile',
          ),
        ],
      ),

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
