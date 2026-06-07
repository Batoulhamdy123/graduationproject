import 'package:flutter/material.dart';
import 'package:graduationproject/features/MainScreen/ServicesScreen/ServiceWidget/ServiceModel.dart';
import 'package:graduationproject/features/MainScreen/ServicesScreen/ServiceWidget/service_card.dart';
import 'package:graduationproject/features/MainScreen/customMainAppbar.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    const Color themeColor = Color(0xFF53B1C7);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: const CustomHomeAppBar(title: 'Services'),
      body: Column(
        children: [
          // 🔄 قائمة الخدمات الديناميكية باستخدام ListView.builder
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(8, 20, 8, 80),
              itemCount: dummyServices
                  .length, // بيعد اللستة تلقائياً على حسب جايبين كام عنصر من الـ API
              itemBuilder: (context, index) {
                // سحب بيانات الخدمة الحالية بناءً على الـ index
                final service = dummyServices[index];

                return Padding(
                  padding: const EdgeInsets.only(
                      bottom: 16.0), // البديل المنسق للـ SizedBox بين العناصر
                  child: ServiceCard(
                    screenWidth: screenWidth,
                    themeColor: themeColor,
                    title: service.title,
                    subtitle: service.subtitle,
                    imagePath: service.imagePath,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => service.nextScreen,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
