import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/MainScreen/Profile/UserProfileCard.dart';
import 'package:graduationproject/features/MainScreen/customMainAppbar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // بيانات مؤقتة تقدري تغيريها براحتك
    const String dummyUserAvatar = 'assets/images/profilePhoto.png';
    const String dummyUserName = 'Khloud Hany';
    const String dummyUserEmail = 'mh2450879@gmail.com';

    return CustomScaffold(
      appBar: const CustomAuthAppBar(
        title: 'About',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            // محتوى الصفحة اللي بيعمل Scroll عشان بيانات السي في الطويلة
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🌟 هنا استدعينا الكارت المشترك ب سطر واحد وبمنتهى النظافة!
                    const UserProfileCard(
                      avatar: dummyUserAvatar,
                      name: dummyUserName,
                      email: dummyUserEmail,
                    ),

                    const SizedBox(height: 24),

                    // 📄 بوكس السي في الكبير المحيط بالبيانات
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFEFEFEF)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.015),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // الاسم بالكامل جوه السي في
                          const Text(
                            'Khloud Hany Elbanhawy',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E1E1E),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'UI/UX Design',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF53B1C7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 16),
                          const Divider(color: Color(0xFFF5F5F5), thickness: 1),
                          const SizedBox(height: 8),

                          // 🕒 هنا مكان إضافة باقي الـ Widgets بتاعت بيانات السي في والـ Experience بعدين
                          const Text(
                            'About Me & Professional Experience will be added here...',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black38,
                              //italic: true,
                            ),
                          ),
                          const SizedBox(height: 100), // مساحة وهمية مؤقتاً
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 🛠️ زرار الـ Edit اللي ثابت تحت في الشاشة زي تصميم الـ Figma بالظبط
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Container(
                width: double.infinity,
                height: 54,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF60ACBF), Color(0xFF3B7D8C)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    // أكشن التعديل
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Edit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
