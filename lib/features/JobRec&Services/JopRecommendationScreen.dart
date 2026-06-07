import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/Model&Data/JobData/JobCard.dart';
import 'package:graduationproject/features/Model&Data/JobData/JonModel.dart'; // تأكدي من صحة المسار عندك

class JopRecommendationScreen extends StatelessWidget {
  const JopRecommendationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // عدد الخيارات الأربعة (All, Viewed, Applied, Saved)
      child: CustomScaffold(
        backgroundColor:
            Colors.white, // 1️⃣ تغيير الباك جراوند لتكون بيضاء بالكامل
        appBar: const CustomAuthAppBar(
          title: 'Job Recommendation',
          actionImagePath: "assets/images/Search Icon.png",
        ),
        body: Column(
          children: [
            Container(
              height: 130,
              width: double.infinity,
              color: const Color(
                  0xFF53B1C7), // الخلفية اللبني الصريحة المعتمدة اللي بتغطي الشاشة
              child: Row(
                children: [
                  // 1️⃣ الجزء الشمال: مساحة النصوص (مستحيل تتداخل مع اللاب توب)
                  Expanded(
                    flex: 55, // واخد مساحة 55% من العرض الكلي
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Job Match Overview',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ' Total matches: 35 Jobs',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          Text(
                            'Top match: 92%',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          Text(
                            'Skill gaps detected: 2',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 2️⃣ الجزء اليمين: الصورة مقصوصة بالـ Clipper ومقلوبة أفقياً تبص شمال
                  Expanded(
                    flex:
                        45, // واخد مساحة 45% من العرض الكلي ليطابق أبعاد التصميم
                    child: ClipPath(
                      clipper:
                          BannerImageClipper(), // الـ Clipper السحري اللي عدلناه فوق لقص حافة الصورة
                      child: Transform.flip(
                        flipX:
                            true, // يقلب الصورة أفقياً عشان اللاب توب يجي على اليمين تماماً
                        child: Image.asset(
                          'assets/images/recommendedservices.png',
                          fit: BoxFit.cover,
                          height: double.infinity,
                          width: double.infinity,
                          alignment: Alignment
                              .centerLeft, // لضمان ثبات زاوية اللاب توب والورقة داخل الكادر
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2️⃣ الـ TabBar (الأزرار الأربعة تظهر أولاً بمستطيلات متساوية)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Container(
                height: 42,
                child: TabBar(
                  isScrollable:
                      false, // مفرود بكامل العرض عشان المستطيلات تطلع متساوية
                  indicatorSize: TabBarIndicatorSize
                      .tab, // الانديكيتور ياخد حجم التاب كامل
                  // تلوين التاب النشط بخلفية مستطيلة بحواف دائرية كبيرة
                  indicator: BoxDecoration(
                    color: const Color(0xFF53B1C7),
                    borderRadius: BorderRadius.circular(
                        1000), // حواف دائرية مستطيلة متناسقة
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      fontFamily: 'Cairo'),
                  unselectedLabelStyle: const TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 13,
                      fontFamily: 'Cairo'),
                  tabs: const [
                    Tab(text: 'All'),
                    Tab(text: 'Viewed'),
                    Tab(text: 'Applied'),
                    Tab(text: 'Saved'),
                  ],
                ),
              ),
            ),

            // 3️⃣ حقل الـ Search بعد الـ Tabs وبداخله أيقونة الفلتر كصورة على اليمين
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(
                      0xFFF9F9F9), // رمادي خفيف جداً للحقل عشان يظهر على الخلفية البيضاء
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    hintText: "Search",
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                    // أيقونة السيرش على الشمال
                    prefixIcon: ImageIcon(
                        AssetImage("assets/images/Search Icon.png"),
                        color: Colors.grey,
                        size: 20),
                    // أيقونة الفلتر كصورة داخل الـ TextField على اليمين خالص (suffixIcon)
                    suffixIcon: GestureDetector(
                      onTap: () {},
                      child: Container(
                        margin:
                            const EdgeInsets.all(1), // تظبيط مكانها جوه الفيلد
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          // color: const Color(0xFF53B1C7).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding:
                            const EdgeInsets.all(8), // تظبيط حجم الصورة جوا
                        child: Image.asset(
                          'assets/images/filterRecom&Job.png', // حطي صورة الفلتر هنا
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 13), // تظبيط محاذاة النص داخلياً
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // 4️⃣ الـ TabBarView (عرض لستة الكروت بناءاً على التاب النشط)
            Expanded(
              child: TabBarView(
                children: [
                  _buildJobListView(JobModel.dummyAllJobs), // لستة All
                  _buildJobListView(JobModel.dummyViewedJobs), // لستة Viewed
                  _buildJobListView(JobModel.dummyAppliedJobs), // لستة Applied
                  _buildJobListView(JobModel.dummySavedJobs), // لستة Saved
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ويدجت مساعدة لبناء الـ ListView بشكل نظيف ومتكرر
  Widget _buildJobListView(List<JobModel> jobsList) {
    if (jobsList.isEmpty) {
      return const Center(
        child: Text(
          "No jobs available in this category",
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      );
    }
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      itemCount: jobsList.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: JobCard(job: jobsList[index]), // استدعاء الـ JobCard الخاص بكِ
        );
      },
    );
  }
}
