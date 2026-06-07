import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/cv_form_text_field.dart';

class AddMoreScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  // 📝 استقبال الـ Controllers والـ Callbacks من بره جاهز للـ API
  final TextEditingController sectionTitleController;
  final TextEditingController descriptionController;
  final VoidCallback onDonePressed;

  AddMoreScreen({
    Key? key,
    required this.sectionTitleController,
    required this.descriptionController,
    required this.onDonePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Add More',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            // 1️⃣ الحقل الأول: عنوان القسم (Section title)
            CvFormTextField(
              label: 'Section title',
              hint: 'Enter section title',
              controller: sectionTitleController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter section title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 2️⃣ الحقل الثاني: الوصف (Description) بمظهر الأسطر المفتوحة بالملي
            CvFormTextField(
              label: 'Description',
              hint:
                  'Write the content for this section as you want it to appear on your CV.',
              controller: descriptionController,
              isDescription: true, // عشان يفتح الأسطر تلقائياً زي الصورة
            ),
            const SizedBox(height: 30),

            // 🏁 زر الـ Done المتناسق مع أبعاد وألوان التصميم
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    onDonePressed(); // بيستدعي الـ Trigger الخارجي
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
