import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/Profile/AboutPage.dart';
import 'package:graduationproject/features/MainScreen/Profile/ProfileOption.dart';
import 'package:graduationproject/features/MainScreen/Profile/UserProfileCard.dart';
import 'package:graduationproject/features/MainScreen/customMainAppbar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomHomeAppBar(title: 'Profile'),
      backgroundColor: const Color(0xFFFAFAFA), // لون الخلفية النظيف
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              UserProfileCard(
                avatar: dummyUserAvatar,
                name: dummyUserName,
                email: dummyUserEmail,
              ),
              const SizedBox(height: 20),

              // 2️⃣ زرار الـ About الملون بالـ Gradient
              Container(
                width: double.infinity,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF60ACBF), Color(0xFF2D5059)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutScreen()));
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 219, 221, 222)
                                  .withOpacity(0.6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.person,
                                color: Color(0xFF3B8091), size: 24),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'About',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    //fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Information about your career',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 219, 221, 222)
                                  .withOpacity(0.6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: Color(0xFF3B8091),
                              size: 15,
                              weight: 100,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 3️⃣ الحاوية الكبيرة (المربع الخارجي اللي لافف كل الخيارات وليه حدود ونفس باك جراوند الـ Figma)
              Container(
                width: double
                    .infinity, // بياخد العرض المتاح مع مراعاة الـ Padding الخارجي للصفحة
                padding: const EdgeInsets.all(
                    12), // المسافة الداخلية اللي بتسيب فراغ بين المربع الكبير والمستطيلات اللي جواه
                decoration: BoxDecoration(
                  color: Colors
                      .white, // لون خلفية المربع الكبير (رمادي باهت مائل للزرقة ناعم جداً)
                  borderRadius: BorderRadius.circular(
                      20), // الحواف الدائرية للمربع الكبير
                  border: Border.all(
                    color: const Color(
                        0xFFE2E9EB), // الخط الخارجي المحيط بالمربع الكبير
                    width: 1.5,
                  ),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dummyProfileOptions.length,
                  itemBuilder: (context, index) {
                    final option = dummyProfileOptions[index];

                    return Container(
                      // التحكم في المسافة بين المستطيلات الداخلية
                      margin: EdgeInsets.only(
                        bottom: index == dummyProfileOptions.length - 1
                            ? 0
                            : 8, // آخر عنصر مياخدش مسافة من تحت
                      ),
                      decoration: BoxDecoration(
                        color: Colors
                            .white, // المستطيلات الداخلية بيضاء صريحة عشان تنطق جوه المربع الرمادي
                        borderRadius:
                            BorderRadius.circular(12), // حواف المستطيل الصغير
                        border: Border.all(
                          color: const Color(
                              0xFFEFEFEF), // خط الحواف النحيفة للمستطيل الصغير
                          width: 1.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(
                                0.01), // شادو خفيف جداً لا يكاد يُرى لعزل بصري نظيف
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                              12), // عشان تأثير الضغطة يفضل جوه حواف المستطيل الصغير
                          onTap: () {
                            print('Tapped on: ${option.title}');
                          },
                          child: Padding(
                            // هنا التحكم في ارتفاع وعرض المستطيل الداخلي (تصغير الـ Vertical يصغر الارتفاع)
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            child: Row(
                              children: [
                                // الأيقونة الأمامية ونقدر نتحكم في حجمها هنا
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF1F8F9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Image.asset(
                                    option.iconPath,
                                    color: const Color(0xFF53B1C7),
                                    width: 24, // حجم الأيقونة أصغر وملموم
                                    height: 24,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // نص الخيار الداخلي
                                Expanded(
                                  child: Text(
                                    option.title,
                                    style: const TextStyle(
                                      fontSize:
                                          16, // خط أنيق ومتناسق مع الحجم الأصغر
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF1E1E1E),
                                    ),
                                  ),
                                ),
                                // السهم الرفيع في النهاية
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xFF1E1E1E),
                                  size:
                                      15, // حجم السهم أصغر ليناسب الارتفاع الجديد
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
