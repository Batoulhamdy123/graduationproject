import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/MainScreen/ZakiChatBot/BaseChatScreen.dart';
import 'package:graduationproject/features/MainScreen/ZakiChatBot/ChatScreen.dart';
import 'package:graduationproject/features/Remaining%20services/AIInterviewSimulation/AIInterviewSimulationWidget/InterviewModel.dart';
import 'package:graduationproject/features/Remaining%20services/AIInterviewSimulation/AIInterviewSimulationWidget/QuestionSectionWidget.dart';

class AIInterviewSimulationScreen extends StatefulWidget {
  const AIInterviewSimulationScreen({Key? key}) : super(key: key);

  @override
  State<AIInterviewSimulationScreen> createState() =>
      _AIInterviewSimulationScreenState();
}

class _AIInterviewSimulationScreenState
    extends State<AIInterviewSimulationScreen> {
  final List<String> categories = [
    'All',
    'Technical',
    'Soft',
    'Problem Solving'
  ];
  String selectedCategory = 'All';

  List<InterviewQuestionModel> getTechnicalQuestions() {
    return dummyQuestions.where((q) => q.category == 'technical').toList();
  }

  List<InterviewQuestionModel> getSoftQuestions() {
    return dummyQuestions.where((q) => q.category == 'soft').toList();
  }

  List<InterviewQuestionModel> getProblemSolvingQuestions() {
    return dummyQuestions
        .where((q) => q.category == 'problem_solving')
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: const CustomAuthAppBar(
        title: 'AI Interview Simulation',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1️⃣ البانر العلوي المتناسق
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(0xFF53B1C7),
              child: Row(
                children: [
                  const Expanded(
                    flex: 55,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Your Interview Readiness',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          SizedBox(height: 6),
                          Text('Total Questions Practiced: 12',
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontFamily: 'Cairo')),
                          Text('Strengths in Answers: 8',
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontFamily: 'Cairo')),
                          Text('Areas to Improve: 4',
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontFamily: 'Cairo')),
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
                          'assets/Icons/AIInterview.png',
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

            // 2️⃣ شريط التبويبات الأفقي
            Container(
              color: Colors.white,
              height: 50,
              width: double.infinity,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedCategory == cat;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = cat;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF53B1C7)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        cat,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Colors.white : Colors.grey[600],
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const Divider(height: 1, thickness: 1, color: Color(0xFFE2E8F0)),

            // 3️⃣ عرض البيانات المفلترة في الـ ListView القابل للـ Scroll
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  if (selectedCategory == 'All') ...[
                    QuestionSectionWidget(
                        title: 'Technical Question',
                        questions: getTechnicalQuestions()),
                    QuestionSectionWidget(
                        title: 'Soft Skills Question',
                        questions: getSoftQuestions()),
                    QuestionSectionWidget(
                        title: 'Problem Solving Question',
                        questions: getProblemSolvingQuestions()),
                  ] else if (selectedCategory == 'Technical') ...[
                    QuestionSectionWidget(
                        title: 'Technical Question',
                        questions: getTechnicalQuestions()),
                  ] else if (selectedCategory == 'Soft') ...[
                    QuestionSectionWidget(
                        title: 'Soft Skills Question',
                        questions: getSoftQuestions()),
                  ] else if (selectedCategory == 'Problem Solving') ...[
                    QuestionSectionWidget(
                        title: 'Problem Solving Question',
                        questions: getProblemSolvingQuestions()),
                  ],
                ],
              ),
            ),

            // 4️⃣ الزرار الثابت بعد تصليح الدالة المكررة بالكامل تنظيفاً للـ Syntax
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    // تم إزالة التكرار والآن يستدعي الـ Dialog مباشرة عند الضغط
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (BuildContext context) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Are you Ready?',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  'The simulation will begin immediately. Make sure you are in a quiet place and your microphone works perfectly.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF64748B),
                                    height: 1.4,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    // زر إلغاء الأمر (Cancel)
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () => Navigator.pop(context),
                                        style: OutlinedButton.styleFrom(
                                          side: const BorderSide(
                                              color: Color(0xFFCBD5E1)),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                        ),
                                        child: const Text(
                                          'Cancel',
                                          style: TextStyle(
                                              color: Color(0xFF64748B),
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Cairo'),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // زر الجاهزية (Ready) اللي بيفتح الشات المشترك
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Navigator.pop(
                                              context); // إغلاق الـ Dialog
                                          // الانتقال لصفحة الشات وتحديد نوعها كمقابلة
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const ChatScreen(
                                                      chatType: 'interview'),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFF53B1C7),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          elevation: 0,
                                        ),
                                        child: const Text(
                                          'Ready',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Cairo'),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF53B1C7),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Start Simulation',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Cairo',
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
