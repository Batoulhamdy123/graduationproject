import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/customMainAppbar.dart';
import 'package:graduationproject/features/Model&Data/JobData/JobCard.dart';
import 'package:graduationproject/features/Model&Data/JobData/JonModel.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/JobDetail/JobDetailsheet.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white, // نفس لون الخلفية المريحة
        appBar: const CustomHomeAppBar(title: 'Jobs'),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          physics: const BouncingScrollPhysics(),
          itemCount: JobModel.dummyTopJobs.length, // داتا الـ Top Jobs
          itemBuilder: (context, index) {
            // بنمسك الوظيفة الحالية بناءً على الـ index عشان نباصيها للـ Modal
            final currentJob = JobModel.dummyJobs[index];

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
