import 'package:flutter/material.dart';

class DiscoverTopPicksBanner extends StatelessWidget {
  const DiscoverTopPicksBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 140, // الارتفاع ثابت ومحكوم تماماً للهوم بيج
      decoration: BoxDecoration(
        color: const Color(0xFFBFE0E6), // درجة اللون اللبني الهادي نفس الديزاين
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // 1. الجزء النصي والأزرار على اليسار (محكوم جوه مساحة ثابتة بدون Expanded رأسي)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width:
                  MediaQuery.of(context).size.width * 0.55, // محكوم أفقيًا كمان
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Discover Top Picks',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3E40),
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    textBaseline: TextBaseline.alphabetic,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    children: const [
                      Text(
                        '+10 ',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3E40),
                          fontFamily: 'Cairo',
                        ),
                      ),
                      Text(
                        'Courses',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // زرار Explore more الأبيض
                  Container(
                    height: 34,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      widthFactor: 1,
                      child: Text(
                        'Explore more',
                        style: TextStyle(
                          color: Color(0xFF53B1C7),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. الجزء الأيمن: صورة اللابتوب المقصوصة بشكل دائري
          Positioned(
            right: -30,
            top: -10,
            bottom: -10,
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/discover_laptop.png', // مسار الصورة عندك
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFF53B1C7).withOpacity(0.3),
                      child: const Icon(Icons.laptop_mac,
                          color: Colors.white, size: 40),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
