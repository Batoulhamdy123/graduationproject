import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Remaining%20services/Career_path_Service/WidgetCarrerPath/CareerPathModel.dart';

class CareerPathScreen extends StatefulWidget {
  const CareerPathScreen({Key? key}) : super(key: key);

  @override
  State<CareerPathScreen> createState() => _CareerPathScreenState();
}

class _CareerPathScreenState extends State<CareerPathScreen> {
  // جلب الداتا المؤقتة جوه الـ State
  List<SkillTaskModel> skillsList = dummySkills;

  // 🌐 متغيرات الـ API المؤقتة للبانر العلوي
  String currentLevel = "Mid-Level";
  String nextLevel = "Senior";

  @override
  Widget build(BuildContext context) {
    // 🧠 حساب الـ Progress ديناميكياً بناءً على الـ Checkboxes المختارة
    int totalSkills = skillsList.length;
    int completedCount =
        skillsList.where((skill) => skill.isCompleted).toList().length;
    int skillsNeeded = totalSkills - completedCount;

    // حساب نسبة الـ Progress (قيمة بين 0.0 و 1.0) عشان نحدد مكان العجلة
    double progressPercentage =
        totalSkills > 0 ? (completedCount / totalSkills) : 0.0;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Career Path ', // العنوان في الـ AppBar
        actionImagePath:
            "assets/images/Search Icon.png", // أيقونة السيرش على اليمين
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1️⃣ الـ Banner العلوي المظبوط بنفس التكتيك وببيانات الـ Career Path
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFF53B1C7),
              child: Row(
                children: [
                  Expanded(
                    flex: 55,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Your Career Path Overview',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          const SizedBox(height: 6),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white),
                              children: [
                                const TextSpan(text: 'Current Level: '),
                                TextSpan(
                                    text: currentLevel,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: Colors.white70),
                              children: [
                                const TextSpan(text: 'Next Level: '),
                                TextSpan(
                                    text: nextLevel,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Text(
                            'Skills Needed: $skillsNeeded',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 45,
                    child: ClipPath(
                      clipper: BannerImageClipper(),
                      child: Transform.flip(
                        flipX: true,
                        child: Image.asset(
                          'assets/images/careerPath.png', // حطي مسار صورتك التعبيرية هنا للبانر
                          fit: BoxFit.cover,
                          height: double.infinity,
                          width: double.infinity,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // 2️⃣ سيكشن الـ Progress Bar الذكي (العجلة الموتوسيكل اللي بتتحرك)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8),
              child: Column(
                children: [
                  // السطر اللي فيه العجلة والـ Rider وبيتحرك أفقياً حسب الـ Progress
                  LayoutBuilder(
                    builder: (context, constraints) {
                      // حساب المساحة المتاحة للحركة عشان العجلة ما تطلعش بره الشاشة
                      double availableWidth = constraints.maxWidth - 40;
                      double bikePosition = progressPercentage * availableWidth;

                      return Stack(
                        children: [
                          const SizedBox(height: 32, width: double.infinity),
                          Positioned(
                            left: bikePosition,
                            child: Image.asset(
                              'assets/Icons/bike_rider.png', // صفيحة أيقونة الراجل بالموتوسيكل بتاعتك هنا
                              width: 32,
                              height: 32,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                // أيقونة احتياطية لو مسار الصورة مش متظبط عندك حالياً
                                return const Icon(Icons.directions_bike,
                                    color: Color(0xFF53B1C7), size: 30);
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 4),
                  // السطر النصي (Mid-Level ---- Senior) وبينهما الـ Progress الخطّي
                  Row(
                    children: [
                      Text(
                        currentLevel,
                        style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Cairo'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progressPercentage, // النسبة الديناميكية
                            minHeight: 10,
                            backgroundColor: Colors.grey[200],
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF53B1C7)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        nextLevel,
                        style: const TextStyle(
                            color: Color(0xFF53B1C7),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cairo'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 3️⃣ لستة الـ Checkboxes اللانهائية والـ Scrollable
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: skillsList.length,
                itemBuilder: (context, index) {
                  final skill = skillsList[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        // الـ Checkbox المخصص الأنيق المطابق لشكل تصميمك
                        Theme(
                          data: ThemeData(
                            unselectedWidgetColor:
                                Colors.grey[400], // لون حواف المربع وهو فاضي
                          ),
                          child: Checkbox(
                            value: skill.isCompleted,
                            activeColor: const Color(
                                0xFF53B1C7), // اللون اللبني عند التفعيل
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4), // حواف دائرية خفيفة للكيرف
                            ),
                            onChanged: (bool? newValue) {
                              setState(() {
                                skill.isCompleted = newValue ?? false;
                              });
                              // 🌐 [مكان الـ API لاحقاً]
                              // هنا مستقبلاً لما تدوسي، هتبعتي للـ API تحديث حالة المهارة دي بالذات للسيرفر
                            },
                          ),
                        ),
                        // النص الخاص بالمهارة
                        Expanded(
                          child: Text(
                            skill.title,
                            style: TextStyle(
                              fontSize: 14.5,
                              color: skill.isCompleted
                                  ? Colors.black87
                                  : Colors.black54,
                              fontWeight: skill.isCompleted
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
