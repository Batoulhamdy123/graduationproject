import 'package:flutter/material.dart';

class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({Key? key}) : super(key: key);

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  // المتغير ده هو اللي هيحدد السيريال أو المكان اللي إحنا واقفين فيه حالياً
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF53B1C7); // اللون الأزرق اللي في الصورة

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,

      // الألوان لما نختار العنصر (Selected)
      selectedItemColor: primaryTeal,
      selectedIconTheme: const IconThemeData(color: primaryTeal, size: 26),
      selectedLabelStyle:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),

      // الألوان لما ميكونش العنصر مختار (Unselected) يفضل رمادي
      unselectedItemColor: Colors.grey.shade400,
      unselectedIconTheme: IconThemeData(color: Colors.grey.shade400, size: 24),
      unselectedLabelStyle: const TextStyle(fontSize: 12),

      showUnselectedLabels: true,
      currentIndex: _currentIndex, // بنربطه بالمتغير عشان يتحدث

      // الفانكشن دي هي اللي بتغير الألوان لما تضغطي على أي أيقونة
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },

      items: const [
        BottomNavigationBarItem(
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
    );
  }
}
