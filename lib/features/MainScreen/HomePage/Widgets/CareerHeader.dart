import 'package:flutter/material.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/Notification/NotificationsScreen.dart';

class CareerHeader extends StatelessWidget {
  const CareerHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final topPadding = mediaQuery.padding.top;

    return Container(
      padding: EdgeInsets.fromLTRB(20, topPadding + 15, 20, 25),
      decoration: const BoxDecoration(
        color: Color(0xFF53B1C7),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Text(
                        'HI, Mariam ',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '👋',
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Text(
                        'Let\'s level up your career today ',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      Text('🚀', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ],
              ),
              // تعديل: استبدال الـ IconButton بصورة الجرس المقصوصة
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(10), // تظبيط حجم الصورة جوا
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const NotificationsScreen()));
                  },
                  child: Image.asset(
                    'assets/images/Notify_icon.png', // حطي صورة الجرس هنا
                    fit: BoxFit.contain,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          // تعديل: السيرش والفلتر بقوا في TextField واحد
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                // تعديل: استبدال أيقونة السيرش الافتراضية بصورة
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12), // تظبيط حجم الصورة جوا
                  child: Image.asset(
                    'assets/images/Search Icon.png', // حطي صورة السيرش هنا
                    fit: BoxFit.contain,
                    color: Colors.grey, // عشان تظهر رمادية
                  ),
                ),
                // تعديل: إدخال الفلتر كصورة في الـ suffixIcon (جوه الفيلد)
                suffixIcon: GestureDetector(
                  onTap: () {},
                  child: Container(
                    margin: const EdgeInsets.all(6), // تظبيط مكانها جوه الفيلد
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B1C7).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.all(8), // تظبيط حجم الصورة جوا
                    child: Image.asset(
                      'assets/images/filter Icon.png', // حطي صورة الفلتر هنا
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
