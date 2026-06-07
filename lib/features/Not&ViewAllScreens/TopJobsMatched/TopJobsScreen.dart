import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Model&Data/JobData/JobCard.dart';
import 'package:graduationproject/features/Model&Data/JobData/JonModel.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/JobDetail/JobDetailsheet.dart';

class TopJobsMatchesScreen extends StatelessWidget {
  TopJobsMatchesScreen({Key? key}) : super(key: key);
  final List<Map<String, dynamic>> topJobsList = [
    {
      'title': 'UI/UX Designer',
      'company': 'EARTH 2.0',
      'location': 'Giza, Egypt',
      'time': '1 day ago',
      'logo': 'assets/images/earth_logo.png', // حطي مسار اللوجو الصح عندك
      'match': 96,
      'description':
          'We are seeking a talented UI/UX Designer with 2+ years of experience in web and mobile design, proficient in wireframing, prototyping, and user-centered design too...',
    },
    {
      'title': 'Product Designer',
      'company': 'Career Craft',
      'location': 'Cairo, Egypt',
      'time': '3 days ago',
      'logo': 'assets/images/career_logo.png',
      'match': 88,
      'description':
          'Looking for a Senior Product Designer to lead our mobile app redesign. Must be strong in visual design and user research...',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        backgroundColor: Colors.white, // نفس لون الخلفية المريحة
        appBar: const CustomAuthAppBar(
          title: 'Top Jobs Matches',
          actionImagePath: "assets/images/Search Icon.png",
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          physics: const BouncingScrollPhysics(),
          itemCount: JobModel.dummyTopJobs.length, // داتا الـ Top Jobs
          itemBuilder: (context, index) {
            // بنمسك الوظيفة الحالية بناءً على الـ index عشان نباصيها للـ Modal
            final currentJob = JobModel.dummyTopJobs[index];

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                // 1️⃣ التريك ده عشان تأثير الضغطة (الـ Ripple) ياخد نفس حواف الكارد وميطلعش بره
                borderRadius: BorderRadius.circular(16),

                // 2️⃣ هنا السحر: أول ما تضغطي يفتح الـ Modal Sheet بالداتا الصح
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => JobDetailsSheet(
                        job: currentJob), // باصينا الـ Object الجاهز بالكامل
                  );
                },

                // الـ UI بتاعك زي ما هو متلمسش ولا هيتغير فيه أي حاجة
                child: JobCard(job: currentJob),
              ),
            );
          },
        ));
  }
}
