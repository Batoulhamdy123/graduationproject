import 'package:flutter/material.dart';

class CustomAuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData? actionIcon;
  final String? actionImagePath;
  final VoidCallback? onActionPressed;

  const CustomAuthAppBar({
    super.key,
    required this.title,
    this.actionIcon, // اختياري
    this.actionImagePath, // اختياري
    this.onActionPressed, // اختياري
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF1F8F9),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: false,
      actions: [
        // 1️⃣ الحالة الأولى: لو باصيتي مسار صورة (Asset Image)
        if (actionImagePath != null)
          IconButton(
            icon: Image.asset(
              actionImagePath!,
              width: 22, // تقدري تتحكمي في المقاس عشان تطلع مظبوطة زي الفيجما
              height: 22,
              fit: BoxFit.contain,
              color: Colors.black,
            ),
            onPressed: onActionPressed ?? () {},
          )
        // 2️⃣ الحالة الثانية: لو ماباصيتيش صورة بس باصيتي أيقونة فلاتر عادية
        else if (actionIcon != null)
          IconButton(
            icon: Icon(actionIcon, color: Colors.black, size: 22),
            onPressed: onActionPressed ?? () {},
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
