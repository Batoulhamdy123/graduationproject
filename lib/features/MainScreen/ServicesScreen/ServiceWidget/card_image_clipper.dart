import 'package:flutter/material.dart';

class CardImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // بيبدأ من نقطة الصفر فوق على الشمال
    path.moveTo(0, 0);

    // بيمشي خط مستقيم لغاية قبل نهاية عرض الكارد المخصص للصورة من فوق
    // وبيرسم منحنى ناعم مائل بيبدأ ضيق من أعلى اليمين
    path.lineTo(size.width * 0.72, 0);

    // بيعمل كيرف خفيف ورايق مائل لأسفل اليمين عشان يدي قصة المثلث المنحني
    path.quadraticBezierTo(
      size.width * 0.82, size.height * 0.35, // نقطة التحكم في الانحناء
      size.width,
      size.height, // النقطة اللي بيوصل ليها تحت خالص (رأس المثلث من أسفل يمين)
    );

    // يقفل الخط تحت خالص للشمال
    path.lineTo(0, size.height);

    // يقفل المسار بالكامل
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
