import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/ArticleScreen/ArticleScreen.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/InsightCard.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/InsightModel.dart';

class CareerInsightsScreen extends StatelessWidget {
  const CareerInsightsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Career Insights',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        physics: const BouncingScrollPhysics(),
        itemCount: InsightModel.dummyInsights.length,
        itemBuilder: (context, index) {
          final currentInsight = InsightModel.dummyInsights[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: GestureDetector(
              onTap: () {
                // الانتقال لصفحة الـ Article وتمرير داتا الكارت اللي اتضغط عليه
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ArticleDetailsScreen(insight: currentInsight),
                  ),
                );
              },
              child: InsightCard(insight: currentInsight),
            ),
          );
        },
      ),
    );
  }
}
