import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Remaining%20services/PersonalityQuestionServices/Widget/PersonalityResultBottomSheet.dart';
import 'Widget/PersonalityQuestionModel.dart'; // تأكدي من عمل import للملف اللي فوق

class PersonalityTestScreen extends StatefulWidget {
  const PersonalityTestScreen({super.key});

  @override
  State<PersonalityTestScreen> createState() => _PersonalityTestScreenState();
}

class _PersonalityTestScreenState extends State<PersonalityTestScreen> {
  // ⚡ هنا بنعرف الـ List اللي هتشيل البيانات.. حالياً واخدة الداتا المؤقتة
  // بعدين لما تربطي الـ API كل اللي هتعمليه إنك هتملي الـ List دي جوه الـ initState
  List<PersonalityQuestionModel> questionsList = [];

  @override
  void initState() {
    super.initState();
    // تحميل البيانات المؤقتة
    questionsList = List.from(dummyPersonalityQuestions);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Personality Career Test',
        actionImagePath:
            "assets/images/Search Icon.png", // أيقونة البحث الفرعية بالـ Appbar
      ),
      body: Column(
        children: [
          // 2️⃣ البانر العلوي الممتد والمظبوط بـ Row و ClipPath التكنيك الجديد المعتمد عندك
          _buildOverviewBanner(),

          // 3️⃣ مؤشر التقدم (Linear Progress Indicator)
          const LinearProgressIndicator(
            value: 0.45,
            backgroundColor: Color(0xffe0e0e0),
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xff5cb2c6)),
            minHeight: 6,
          ),

          // باقي محتوى الصفحة ديناميكي بناءً على داتا الموديل
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              itemCount: questionsList.length +
                  1, // +1 عشان الهيدر (Test Sections) يظهر كأنه عنصر في اللستة وميعملش مشاكل
              itemBuilder: (context, index) {
                if (index == 0) {
                  // أول عنصر هو عنوان الـ Sections
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text(
                      'Test Sections',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  );
                }

                // باقي العناصر هي الأسئلة من الـ Model مباشرة
                final questionItem = questionsList[index - 1];
                return _buildQuestionCard(questionItem);
              },
            ),
          ),

          // 5️⃣ زر الـ Get Result السفلي الثابت
          _buildGetResultButton(),
        ],
      ),
    );
  }

  // 🛠️ تم تعديل البانر هنا بالظبط ليتطابق مع الـ Row والـ ClipPath المقصوص بنجاح
  Widget _buildOverviewBanner() {
    return Container(
      height: 130,
      width: double.infinity,
      color: const Color(0xFF53B1C7),
      child: Row(
        children: [
          // القسم الأيسر: النصوص والبيانات المستخرجة
          Expanded(
            flex: 55,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Your Personality Overview',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 6),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                      children: [
                        TextSpan(text: 'Test Status: '),
                        TextSpan(
                          text: 'Completed',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                      children: [
                        TextSpan(text: 'Estimated Time: '),
                        TextSpan(
                          text: '10-15 min',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    'Suggested Courses : 3',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
          ),

          // القسم الأيمن: صورة البانر المقصوصة بنفس الأسلوب المعتمد بالتطبيق
          Expanded(
            flex: 45,
            child: ClipPath(
              clipper: BannerImageClipper(),
              child: Transform.flip(
                flipX: true,
                child: Image.asset(
                  'assets/Icons/PersonalityCareer.png', // مسار صورة الـ Test المخصصة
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
    );
  }

  // كارد السؤال المربوط بالـ Model مباشرة
  Widget _buildQuestionCard(PersonalityQuestionModel question) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.15), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question.questionText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),

          // سطر الـ 7 دوائر التقييمية
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              int circleIndex = index + 1;
              bool isSelected = question.selectedAnswer == circleIndex;

              // تحديد الألوان حسب مكان الدائرة
              Color baseColor;
              if (circleIndex < 4) {
                baseColor = const Color(0xff5cb2c6); // Agree
              } else if (circleIndex == 4) {
                baseColor = Colors.grey; // Neutral
              } else {
                baseColor = const Color(0xfff0a8b8); // Disagree
              }

              // تحديد المقاسات المتدرجة للدوائر من الأطراف للمنتصف
              double outerSize = 34;
              if (circleIndex == 2 || circleIndex == 6) outerSize = 28;
              if (circleIndex == 3 || circleIndex == 5) outerSize = 24;
              if (circleIndex == 4) outerSize = 22;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    question.selectedAnswer = circleIndex;
                  });
                },
                child: Container(
                  width: outerSize,
                  height: outerSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: baseColor,
                      width: 2,
                    ),
                    color: isSelected ? baseColor : Colors.transparent,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : null,
                ),
              );
            }),
          ),
          const SizedBox(height: 6),

          // نصوص التوضيح التحتية (Agree / Disagree)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Agree',
                style: TextStyle(
                  color: Color(0xff5cb2c6),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Disagree',
                style: TextStyle(
                  color: Color(0xfff0a8b8),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
// 1. تأكدي إنك عملتي import للملف الجديد فوق خالص:
// import 'PersonalityResultBottomSheet.dart';

  Widget _buildGetResultButton() {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 10),
      color: Colors.transparent,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // طباعة الإجابات في الـ Console للتأكد
          for (var q in questionsList) {
            print(
                "Question ID: ${q.id} -> Selected Circle: ${q.selectedAnswer}");
          }

          // ⚡ سطر واحد سحري هيستدعي الـ Bottom Sheet المنفصلة كاملة وجاهزة
          PersonalityResultBottomSheet.show(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff5cb2c6),
          minimumSize: const Size(double.infinity, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Get Result',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
      ),
    );
  }
}

// 📐 كليبر قص الخلفية لضمان تطابق التصميم وانسيابيته (تأكدي إنه موجود عندك أو عرفيه هنا)
class BannerImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(size.width * 0.25, 0); // نقطة البداية المائلة من الأعلى
    path.lineTo(0, size.height); // النزول لأسفل اليسار بميلان
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
