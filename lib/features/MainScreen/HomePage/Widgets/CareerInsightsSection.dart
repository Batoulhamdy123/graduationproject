import 'package:flutter/material.dart';

import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/CareerInsightsScreens.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/InsightModel.dart';
import 'HomeInsightCard.dart';

class CareerInsightsSection extends StatelessWidget {
  const CareerInsightsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // الحسبة الذهبية: عشان يظهر كارد كامل والتاني يظهر حتة منه بالعرض (كارد وربع)
    final cardWidth = (screenWidth - 40) / 1.45;

    final int maxItemsInHome = 3;
    final int displayCount = InsightModel.dummyInsights.length > maxItemsInHome
        ? maxItemsInHome
        : InsightModel.dummyInsights.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // هيدر السيكشن
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Career Insights',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
                fontFamily: 'Cairo',
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CareerInsightsScreen(),
                  ),
                );
              },
              child: const Text(
                'View All',
                style: TextStyle(
                  color: Color(0xFF53B1C7),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // ⚡ تعديل الارتفاع لـ 185 عشان يحتوي طول الكارد الجديد والـ BoxShadow بتاعه بدون أي خناقة constraints
        SizedBox(
          height: 185,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: displayCount,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 14.0),
                child: HomeInsightCard(
                  insight: InsightModel.dummyInsights[index],
                  cardWidth: cardWidth,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
