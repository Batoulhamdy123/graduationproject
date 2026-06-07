import 'package:flutter/material.dart';

class AboutTextField extends StatelessWidget {
  final TextEditingController controller;

  const AboutTextField({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: null, // بيسمح بعدد لا نهائي من الأسطر عشان يكتب براحته
      minLines: 4, // بيحدد أقل عدد من الأسطر عشان يدي شكل البوكس الكبير
      keyboardType: TextInputType.multiline,
      style: const TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
      decoration: InputDecoration(
        //labelText: 'About me',
        hintText:
            'Write a short summary about yourself, your experience, and your career goals.',
        hintStyle: const TextStyle(color: Color(0xFFB0B4B5), fontSize: 13),
        labelStyle: const TextStyle(
          color: Colors.black54,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          fontFamily: 'Cairo',
        ),
        floatingLabelBehavior:
            FloatingLabelBehavior.always, // بيفضل الـ Label فوق دايماً
        contentPadding: const EdgeInsets.all(14),
        // حدود الحقل المتناسقة مع ديزاين التطبيق بالمللي يابو الصحاب
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF53B1C7), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF53B1C7), width: 1.8),
        ),
      ),
    );
  }
}
