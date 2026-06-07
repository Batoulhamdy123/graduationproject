import 'package:flutter/material.dart';

class BannerImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // يبدأ من أعلى اليمين (نقطة العرض الكامل للـ Container الخاص بالصورة)
    path.moveTo(size.width, 0);

    // يمشي خط مستقيم لليسار لغاية بداية قصة الكيرف من فوق
    path.lineTo(size.width * 0.28, 0);

    // يرسم المنحنى الناعم المائل لأسفل اليسار ليصنع تأثير المثلث المنسق
    path.quadraticBezierTo(
      size.width * 0.18,
      size.height * 0.25, // نقطة التحكم في الانحناء (Control Point)
      0, size.height, // النقطة النهائية تحت خالص على الشمال
    );

    // يمشي خط مستقيم لليمين تحت خالص عشان يقفل القاعدة
    path.lineTo(size.width, size.height);

    // يقفل المسار
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
