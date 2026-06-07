import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/cv_form_text_field.dart';

class CertificatesScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  // 📝 بنستقبل الـ Controllers ومسار الأيقونة والدالة من بره
  final TextEditingController certificateController;
  final TextEditingController additionalInfoController;
  final String? linkIconPath;
  final VoidCallback onDonePressed;

  CertificatesScreen({
    Key? key,
    required this.certificateController,
    required this.additionalInfoController,
    this.linkIconPath,
    required this.onDonePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Certificates',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            // 1️⃣ الحقل الأول: اسم الشهادة (مع أيقونة اللينك الممررة كصورة)
            CvFormTextField(
              label: 'Certificate',
              hint: 'Enter certificate',
              controller: certificateController,
              suffixIconPath:
                  linkIconPath, // 🔗 باصينا الصورة هنا عشان تطلع في الـ suffixIcon
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter certificate name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 2️⃣ الحقل الثاني: معلومات إضافية (مفتوح الأسطر زي الديزاين)
            CvFormTextField(
              label: 'Additional information',
              hint: 'e.g. Level 1 and 2',
              controller: additionalInfoController,
              isDescription:
                  true, // عشان ياخد الـ minLines والـ maxLines المفتوحة
            ),
            const SizedBox(height: 30),

            // 🏁 زر الـ Done المتناسق مع التصميم
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    onDonePressed(); // تنفيذ دالة الـ API
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF53B1C7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Cairo'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
