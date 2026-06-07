import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // 🌟 زاد السطر ده عشان نقفل الحقل على الأرقام والسلاش فقط

class CvFormTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final String? suffixIconPath;
  final bool isDescription;
  final TextInputType? keyboardType; // 🌟 زاد استقبال نوع الكيبورد
  final String? Function(String?)? validator; // 🌟 زاد استقبال الفاليديشن

  const CvFormTextField({
    Key? key,
    required this.label,
    required this.hint,
    required this.controller,
    this.suffixIconPath,
    this.isDescription = false,
    this.keyboardType, // تمرير اختياري
    this.validator, // تمرير اختياري
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: isDescription ? null : 1,
      minLines: isDescription ? 5 : 1,
      keyboardType: keyboardType ??
          (isDescription ? TextInputType.multiline : TextInputType.text),
      validator: validator, // 🔗 ربط الفاليديشن بالـ TextFormField فوراً

      // 🔒 لو الكيبورد أرقام، السطر ده بيمنع كتابة أي حروف تماماً وبيقبل الأرقام والسلاش (/) بس للتواريخ
      inputFormatters: keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9/]'))]
          : null,

      style: const TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black26, fontSize: 13),
        labelStyle: const TextStyle(
          color: Color(0xFF62686A),
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Cairo',
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),

        suffixIcon: suffixIconPath != null
            ? Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset(
                  suffixIconPath!,
                  width: 20,
                  height: 20,
                ),
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF53B1C7), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF53B1C7), width: 1.8),
        ),
        // ⚠️ حدود الحقل في حالة وجود إيرور عشان الديزاين يفضل منسق وميبوظش
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1.8),
        ),
      ),
    );
  }
}
