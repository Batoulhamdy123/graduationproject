import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Course%20rec.%20service/LessonDetail/Model/CommentModel.dart';
import 'package:graduationproject/features/Course%20rec.%20service/LessonDetail/Model/LessonDetailModel.dart';
import 'package:graduationproject/features/Course%20rec.%20service/LessonDetail/WidgetLesson/LessonCommentWidget.dart';
import 'package:graduationproject/features/CustomScafold.dart';

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({Key? key}) : super(key: key);

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  // 🎮 وحدة التحكم في النص المكتوب جوه حقل الـ Add Comment
  final TextEditingController _commentController = TextEditingController();

  // جلب الداتا المؤقتة لتكون في الـ State بتاعة الشاشة
  final LessonDetailModel lessonData = dummyLessonDetail;

  // 🚀 دالة إضافة الكومنت محلياً وتهيئتها للـ API مستقبلاً
  void _addNewComment() {
    final String enteredText = _commentController.text.trim();

    if (enteredText.isEmpty) return; // لو مفيش كتابة مش هنعمل حاجة

    // 1️⃣ إنشاء كائن الكومنت الجديد بداتا اليوزر الحالية
    final newComment = CommentModel(
      userName: 'Your Name (You)', // اسم اليوزر الحالي
      text: enteredText,
      userAvatar: 'assets/images/my_avatar.png', // صورة اليوزر الحالي
    );

    // 2️⃣ تحديث الشاشة وإضافة الكومنت للقائمة ليتوسع السيكشن تلقائياً
    setState(() {
      lessonData.comments.add(newComment);
    });

    // 🌐 [مكان ربط الـ API مستقبلاً]
    // هنا مستقبلاً هتنادي على الـ Controller أو الـ Bloc بتاعك كدة:
    // commentBloc.add(PostCommentToServer(courseId: ..., text: enteredText));
    // حالياً السطر ده مش مستدعي حاجة للـ API وشغال محلياً بنجاح!

    // 3️⃣ تفريغ الحقل بعد الإرسال وقفل الكيبورد
    _commentController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _commentController.dispose(); // تنظيف الـ Controller من الذاكرة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final video = lessonData.videoDetails;
    final commentsList = lessonData.comments;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Figma',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1️⃣ مشغل الفيديو (Figma Video UI)
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    video.videoThumbnail,
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(Icons.play_arrow,
                        color: Colors.white, size: 40),
                  ),
                  const Positioned(
                    top: 12,
                    right: 12,
                    child: Icon(Icons.settings, color: Colors.white, size: 22),
                  ),
                  const Positioned(
                    bottom: 12,
                    right: 12,
                    child:
                        Icon(Icons.fullscreen, color: Colors.white, size: 26),
                  ),
                ],
              ),

              // 2️⃣ تفاصيل العنوان والـ Actions
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${video.id} - ${video.title}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              '${video.rating}',
                              style: const TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '${video.mindescription}',
                          style: const TextStyle(
                            color: Color.fromARGB(255, 111, 111, 111),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(video.timeAgo,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12)),
                        const SizedBox(width: 20),
                        Text(video.duration,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12)),
                        const SizedBox(width: 20),
                        Text(video.views,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActionButton(Icons.thumb_up_outlined, 'Like'),
                        _buildActionButton(
                            Icons.thumb_down_outlined, 'Dislike'),
                        _buildActionButton(Icons.reply, 'Share', isShare: true),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    const SizedBox(height: 16),

                    // 3️⃣ سيكشن الـ Description
                    const Text(
                      'Description',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo'),
                    ),
                    const SizedBox(height: 6),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            height: 1.4,
                            fontFamily: 'Cairo'),
                        children: [
                          TextSpan(text: video.description),
                          const TextSpan(
                            text: ' Read More',
                            style: TextStyle(
                                color: Color(0xFF53B1C7),
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 4️⃣ سيكشن الكومنتات الذكي (يتوسع تلقائياً ويقبل الإضافة الحية)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F2F6), // الخلفية اللبني حسب التصميم
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Comment',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontFamily: 'Cairo'),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${commentsList.length}', // العداد بيتحدث تلقائياً مع كل إضافة
                          style: const TextStyle(
                              fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // حقل إضافة تعليق تفاعلي بالكامل
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.grey,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            height: 40,
                            padding: const EdgeInsets.only(left: 16, right: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller:
                                        _commentController, // ربط الـ Controller
                                    onSubmitted: (_) =>
                                        _addNewComment(), // الإرسال عند ضغط enter في الكيبورد
                                    decoration: const InputDecoration(
                                      hintText: 'Add comment',
                                      hintStyle: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                          fontFamily: 'Cairo'),
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding:
                                          EdgeInsets.symmetric(vertical: 10),
                                    ),
                                  ),
                                ),
                                // أيقونة الإرسال اللطيفة
                                IconButton(
                                  icon: const Icon(Icons.send,
                                      color: Color(0xFF53B1C7), size: 18),
                                  onPressed:
                                      _addNewComment, // تنفذ دالة الإضافة عند الضغط عليها
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // عرض التعليقات الحية (السيكشن بيكبر ويتوسع تلقائياً بناءً على طول القائمة)
                    Column(
                      children: commentsList.map((commentItem) {
                        return LessonCommentWidget(comment: commentItem);
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label,
      {bool isShare = false}) {
    return Row(
      children: [
        Transform.flip(
          flipX: isShare,
          child: Icon(icon, color: Color(0xFF60ACBF), size: 20),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
              color: Color(0xFF60ACBF), fontSize: 13, fontFamily: 'Cairo'),
        ),
      ],
    );
  }
}
