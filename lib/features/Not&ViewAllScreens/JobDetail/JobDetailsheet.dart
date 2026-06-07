import 'package:flutter/material.dart';
import 'package:graduationproject/features/Model&Data/JobData/JobCard.dart';

class JobDetailsSheet extends StatefulWidget {
  final dynamic job; // بيستقبل الـ JobModel بتاعك مباشرة

  const JobDetailsSheet({Key? key, required this.job}) : super(key: key);

  @override
  State<JobDetailsSheet> createState() => _JobDetailsSheetState();
}

class _JobDetailsSheetState extends State<JobDetailsSheet> {
  bool isAlertOn = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height *
          0.88, // الارتفاع المثالي لمحتوى الصورة
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        children: [
          // خط السحب العلوي النحيف
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
                color: const Color(0xFFDCDCDC),
                borderRadius: BorderRadius.circular(10)),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1️⃣ اسم الشركة واللوجو في الصف الأول فوق خالص
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          widget.job.companyLogo,
                          width: 28,
                          height: 28,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.job.companyName.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black54,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.more_vert, color: Colors.black87),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 2️⃣ اسم الوظيفة بخط عريض وواضح تحت اللوجو
                  Text(
                    widget.job.jobTitle,
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1E1E)),
                  ),
                  const SizedBox(height: 8),

                  // 3️⃣ الموقع مع الأيقونة، ونوع العمل، والمدة مفصولين بنقاط
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 16, color: Color(0xFF53B1C7)),
                      const SizedBox(width: 4),
                      Text(
                        widget.job.location,
                        style: const TextStyle(
                            color: Colors.black45,
                            fontSize: 13,
                            fontWeight: FontWeight.w500),
                      ),
                      const Text(" • ",
                          style: TextStyle(
                              color: Colors.black45,
                              fontWeight: FontWeight.bold)),
                      Text(
                        widget.job.timeAgo,
                        style: const TextStyle(
                            color: Colors.black45, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 4️⃣ سطور الإحصائيات الـ Bullet Points زي الاسكرينة بالظبط
                  _buildBulletRow('Over 100 people applied to this job'),
                  const SizedBox(height: 8),
                  _buildBulletRowWithHighlight(
                    'Job matched to your profile with up to ',
                    '${widget.job.matchPercentage}% accuracy',
                  ),
                  const SizedBox(height: 20),

                  // 5️⃣ التاجز (Remote , Full-time) محددة وواضحة وداخلها علامة الـ الصح
                  Row(
                    children: [
                      _buildPillTag('Remote'),
                      const SizedBox(width: 10),
                      _buildPillTag('Full-time'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 6️⃣ About the job
                  const Text(
                    'About the job',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1E1E)),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'We are seeking a talented UI/UX Designer with 2+ years of experience in web and mobile design, proficient in wireframing, prototyping, and user-centered design too...',
                    style: TextStyle(
                        color: Colors.black54, fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 24),

                  // 7️⃣ الـ Job Alert تعديل: في Row عادي جداً بدون أي بوكس ملون خلفه
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'This job alert is on',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF1E1E1E)),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${widget.job.jobTitle}, Egypt',
                            style: const TextStyle(
                                color: Colors.black38, fontSize: 12),
                          ),
                        ],
                      ),
                      Switch(
                        value: isAlertOn,
                        onChanged: (val) => setState(() => isAlertOn = val),
                        activeColor: const Color(0xFF53B1C7),
                        activeTrackColor:
                            const Color(0xFF53B1C7).withOpacity(0.3),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 8️⃣ قسم More Jobs وبداخله نفس كارد الوظائف الأساسي بتاعك
                  const Text(
                    'More Jobs',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1E1E)),
                  ),
                  const SizedBox(height: 12),

                  // استدعينا الـ JobCard بتاعك مباشرة لتوحيد التصميم
                  JobCard(job: widget.job),
                  const SizedBox(height: 16),

                  // 9️⃣ زرار See more jobs like this ينقلك لصفحة الـ Jobs
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context); // قفل الموديل أولاً
                      // حطي هنا النفيجيشن لصفحة الوظائف الأساسية، مثلاً:
                      // _onTabChanged(1); لو بتستخدمي الـ index بتاع الـ MainScreen
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                            color: const Color(0xFFDCE2E4), width: 1.5),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'See more jobs like this',
                            style: TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.w600,
                                fontSize: 14),
                          ),
                          SizedBox(width: 6),
                          Icon(Icons.arrow_forward,
                              size: 16, color: Colors.black54),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // 🔟 زراير الـ Apply و Save السفلية الثابتة بنفس الألوان والانحناءات
          Container(
            padding:
                const EdgeInsets.only(left: 24, right: 24, bottom: 32, top: 12),
            decoration: const BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                            0xFF53B1C7), // لون الديزاين اللبني الموحد
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Apply ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                // fontWeight: FontWeight.bold
                              )),
                          SizedBox(width: 6),
                          Icon(Icons.open_in_new,
                              size: 16, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 5,
                  child: SizedBox(
                    height: 52,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: Color(0xFF53B1C7), width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                      ),
                      child: const Text('Save',
                          style: TextStyle(
                              color: Color(0xFF53B1C7),
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ميثود مساعدة لرسم سطر الـ Bullet Point العادي
  Widget _buildBulletRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ',
            style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.bold)),
        Expanded(
            child: Text(text,
                style: const TextStyle(
                    color: Colors.black54, fontSize: 13.5, height: 1.3))),
      ],
    );
  }

  // ميثود مساعدة لرسم الـ Bullet Point اللي فيها تلوين للـ Accuracy باللبني
  Widget _buildBulletRowWithHighlight(String normalText, String highlightText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ',
            style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.bold)),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 13.5,
                  height: 1.3,
                  fontFamily: 'Urbanist'),
              children: [
                TextSpan(text: normalText),
                TextSpan(
                    text: highlightText,
                    style: const TextStyle(
                        color: Color(0xFF53B1C7), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ميثود مساعدة لرسم الـ Pill Tags الدائرية وعلامة الصح جواها بالملي
  Widget _buildPillTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: const Color(0xFF6F6F6F), width: 1), // إطار واضح ومحدد
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.done,
              size: 16, color: Colors.black87), // علامة الصح النظيفة
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
