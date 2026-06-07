import 'package:flutter/material.dart';
import 'package:graduationproject/features/Model&Data/JobData/JobCard.dart';
import 'package:graduationproject/features/Model&Data/JobData/JonModel.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/TopJobsMatched/TopJobsScreen.dart';

class TopJobsSection extends StatelessWidget {
  const TopJobsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Top Jobs Matches',
              style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E1E1E)),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => TopJobsMatchesScreen()),
                );
              },
              child: const Text(
                'View All',
                style: TextStyle(
                    color: Color(0xFF53B1C7),
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 105, // الارتفاع المناسب للكارد وهو ملموم أفقيًا
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: JobModel.dummyTopJobs.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: JobCard(
                  job: JobModel.dummyTopJobs[index],
                  width: 280, // العرض المناسب للكارد الأفقي في الهوم
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
