import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/AboutCreateCV/AboutCVWidget/about_text_field.dart';
import 'package:graduationproject/features/CustomScafold.dart';

class AboutMeScreen extends StatefulWidget {
  const AboutMeScreen({Key? key}) : super(key: key);

  @override
  State<AboutMeScreen> createState() => _AboutMeScreenState();
}

class _AboutMeScreenState extends State<AboutMeScreen> {
  // 📝 الـ Controller جاهز فوراً لإرسال واستقبال نصوص الـ API
  final TextEditingController _aboutController = TextEditingController();

  @override
  void dispose() {
    _aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'About ', // العنوان في الـ AppBar
        actionImagePath:
            "assets/images/Search Icon.png", // أيقونة السيرش على اليمين
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              children: [
                AboutTextField(controller: _aboutController),

                const SizedBox(height: 35),

                // 🏁 زر الحفظ المعتمد (Done) جاهز فوراً لربط استدعاء الـ API يابو الصحاب
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      // 🔌 جاهز ومستعد لجمع الداتا وإرسالها للـ API:
                      // print(_aboutController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF53B1C7), // لون الزرار
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16)), // حواف الزرار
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
        ],
      ),
    );
  }
}
