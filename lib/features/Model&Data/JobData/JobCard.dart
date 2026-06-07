import 'package:flutter/material.dart';
import 'package:graduationproject/features/Model&Data/JobData/JonModel.dart';

class JobCard extends StatelessWidget {
  final JobModel job;
  final double? width; // اختياري عشان لو استعملناه أفقي في الهوم

  const JobCard({Key? key, required this.job, this.width}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardHeight = screenWidth * 0.24;

    return Container(
      width: width ?? (screenWidth - 32),
      height: cardHeight,
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFCACDCE)),
      ),
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // لوجو الشركة (بطول الكارت بالكامل)
              Container(
                width: cardHeight * 0.65, // العرض متناسق مع الارتفاع الجديد
                height: double.infinity, // مفرود بكامل الطول
                decoration: BoxDecoration(
                  color: job.fallbackColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    job.companyLogo,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.business, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // تفاصيل الكلام
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment:
                      MainAxisAlignment.center, // توسيط محكم للكلام
                  children: [
                    // عنوان الوظيفة
                    Text(
                      job.jobTitle,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color(0xFF1E1E1E)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),

                    // اللوكيشن والمكان
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: Color(0xFF53B1C7), size: 13),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            job.location,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 11),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // الوقت
                    Text(
                      job.timeAgo,
                      style: const TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                ),
              ),
              // 💡 سيبنا مسافة فارغة في آخر الـ Row (عرض 45 بكسل) عشان نضمن إن النصوص مستحيل تدخل تحت الأيقونة أو النسبة المئوية
              const SizedBox(width: 45),
            ],
          ),

          // أيقونة الثلاث نقاط أعلى اليمين
          const Positioned(
            top: 2, // ترحيل بسيط جداً لتفادي الحافة
            right: 0,
            child: Icon(Icons.more_vert, color: Colors.black54, size: 20),
          ),

          // النسبة المئوية أسفل يمين الكارد بالظبط (bottom: 0, right: 0)
          Positioned(
            bottom: 0, // ترحيل بسيط عشان متبقاش لازقة في الخط الخارجي بالملي
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F8F9),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                job.matchPercentage,
                style: const TextStyle(
                    color: Color(0xFF53B1C7),
                    fontSize: 10,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
