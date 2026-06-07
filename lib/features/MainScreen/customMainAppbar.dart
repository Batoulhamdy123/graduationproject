import 'package:flutter/material.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/Notification/NotificationsScreen.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title; // المتغير اللي هيغير اسم الصفحة

  const CustomHomeAppBar({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    const Color themeColor = Color(0xFF53B1C7);

    return Container(
      width: double.infinity,
      // زدنا الارتفاع قليلاً ليتناسب مع الـ PreferredSize
      padding: EdgeInsets.fromLTRB(20, statusBarHeight + 10, 20, 15),
      decoration: const BoxDecoration(
        color: themeColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // اسم الصفحة المتغير بناءً على ما يتم تمريره
          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight:
                  FontWeight.bold, // يمكنكِ تفعيلها أو تعديلها حسب رغبتك
            ),
          ),
          // الأيقونات الثابتة على اليمين
          Row(
            children: [
              _buildAppBarIcon(
                imagePath: 'assets/images/Search Icon.png',
                fallbackIcon: Icons.search,
                onTap: () {},
              ),
              const SizedBox(width: 12),
              _buildAppBarIcon(
                imagePath: 'assets/images/Notify_icon.png',
                fallbackIcon: Icons.notifications_none,
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const NotificationsScreen()));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ميثود بناء الأيقونات انتقلت هنا لتصبح داخل الكلاس
  Widget _buildAppBarIcon({
    required String imagePath,
    required IconData fallbackIcon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          imagePath,
          color: Colors.white,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              Icon(fallbackIcon, color: Colors.white, size: 22),
        ),
      ),
    );
  }

  // تحديد الحجم المفضل للـ AppBar (مهم جداً لعمل الـ implements)
  @override
  Size get preferredSize => const Size.fromHeight(110);
}
