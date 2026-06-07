import 'package:flutter/material.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseDetail/DetailWidget/CourseDetailModel.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseRecommendation/CourseWidget/CourseRecModel.dart';
import 'package:graduationproject/features/Course%20rec.%20service/LessonDetail/LessonDetailScreen.dart';

class CourseDetailScreen extends StatelessWidget {
  final CourseRecModel courseRec;
  const CourseDetailScreen({Key? key, required this.courseRec})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // جلب الداتا المؤقتة (وجاهزة تتبدل بـ داتا الـ API فوراً)
    final CourseDetailModel course = dummyFigmaDetails;

    // 🚀 الحل هنا: منع نظام التشغيل من عمل Highlight أو خطوط صفراء تحت النص تماماً
    return SelectionContainer.disabled(
      child: DraggableScrollableSheet(
        initialChildSize:
            0.85, // الارتفاع المبدئي للشيت عند الفتح (85% من الشاشة)
        minChildSize: 0.5, // أقل حد للسحب لأسفل قبل الإغلاق
        maxChildSize: 0.95, // أقصى حد يتمدد ليه الشيت لأعلى
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                    28), // تدوير الحواف العلوية لتناسب الـ BottomSheet
                topRight: Radius.circular(28),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
              child: Column(
                children: [
                  // 1️⃣ الجزء العلوي: الخلفية الملونة وعليها لوجو الكورس الكبير مع مؤشر السحب اللطيف
                  Container(
                    width: double.infinity,
                    color: const Color(0xFFE4F2F6),
                    padding: const EdgeInsets.only(bottom: 24, top: 12),
                    child: Column(
                      children: [
                        // مقبض سحب رمادي صغير يعطي إيحاء السحب للمستخدم
                        Container(
                          width: 45,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: Image.asset(
                            course.imagePath,
                            height: 120,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 2️⃣ تفاصيل الكورس (الاسم، التقييم، الوصف، بيانات المدرس، والدروس)
                  Expanded(
                    child: ListView(
                      controller:
                          scrollController, // 🌟 ربط السحب والـ Scroll بالـ Sheet ذكياً
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(20),
                      children: [
                        // العنوان والتقييم في Row واحد
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              course.title,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.amber, size: 20),
                                const SizedBox(width: 4),
                                Text(
                                  '${course.rating}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // وصف الكورس
                        Text(
                          course.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black45,
                            fontFamily: 'Cairo',
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // السطر الرمادي اللي فيه (الوقت، الفيديوهات، الساعات، المشاهدات)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildMetaText(course.timeAgo),
                            _buildMetaText('${course.videoCount} Videos'),
                            _buildMetaText(course.durationHours),
                            _buildMetaText(course.views),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // بيانات المدرس (الصورة والاسم)
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.grey[200],
                              backgroundImage:
                                  AssetImage(course.instructorImagePath),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              course.instructorName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // 3️⃣ قائمة الفيديوهات / الدروس (تم تحويلها لـ Column لضمان انسيابية الـ Scroll الموحد)
                        Column(
                          children: course.lessons.map((lesson) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const LessonDetailScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 16),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      color: const Color(0xFFEFEFEF), width: 1),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.01),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // صورة الفيديو وعليها زرار الـ Play بالـ Stack
                                    Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: Image.asset(
                                            lesson.thumbnailPath,
                                            width: 65,
                                            height: 65,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.black.withOpacity(0.2),
                                            shape: BoxShape.circle,
                                          ),
                                          padding: const EdgeInsets.all(6),
                                          child: const Icon(Icons.play_arrow,
                                              color: Colors.white, size: 18),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 14),

                                    // تفاصيل الدرس (رقم الدرس، العنوان، الوقت، والـ Progress)
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                '${lesson.id} - ${lesson.title}',
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black87,
                                                  fontFamily: 'Cairo',
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const Spacer(),
                                              const Icon(Icons.star,
                                                  color: Colors.amber,
                                                  size: 14),
                                              const SizedBox(width: 2),
                                              Text(
                                                '${lesson.rating}',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black45),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            lesson.duration,
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.black38),
                                          ),
                                          const SizedBox(height: 8),

                                          // مؤشر التقدم (الخط اللي تحت الفيديو)
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(2),
                                            child: LinearProgressIndicator(
                                              value: lesson.progress,
                                              minHeight: 4,
                                              backgroundColor:
                                                  const Color(0xFFEAEAEA),
                                              valueColor:
                                                  const AlwaysStoppedAnimation<
                                                      Color>(Color(0xFF53B1C7)),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // الـ Widget المساعد لكتابة النصوص الرمادية الصغيرة في سطر البيانات
  Widget _buildMetaText(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        color: Colors.black38,
        fontFamily: 'Cairo',
      ),
    );
  }
}
