import 'package:flutter/material.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/CareerInsights/InsightModel.dart';

class InsightCard extends StatefulWidget {
  final InsightModel insight;

  const InsightCard({Key? key, required this.insight}) : super(key: key);

  @override
  State<InsightCard> createState() => _InsightCardState();
}

class _InsightCardState extends State<InsightCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343,
      // height: 220,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(
            0xFFF4F9FA), // الخلفية الفاتحة المريحة للعين نفس الاسكرينة
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior:
          Clip.antiAlias, // عشان حواف الصورة الكبيرة تلتزم بانحناء الكارد
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. الصورة الكبيرة (البانر)
          Container(
            width: double.infinity,
            height: 100, // المقاس الهندسي المظبوط للارتفاع
            child: Image.asset(
              widget.insight.bannerImage,
              fit: BoxFit.cover,
            ),
          ),

          // 2. تفاصيل الكارت (العنوان، الكاتب، الأزرار)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عنوان المقال
                Text(
                  widget.insight.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),

                // صف الكاتب والتحكم (الحفظ / الـ 3 نقط)
                Row(
                  children: [
                    // صورة الكاتب الدائرية الصغيره
                    CircleAvatar(
                      radius: 12,
                      backgroundImage: AssetImage(widget.insight.authorImage),
                    ),
                    const SizedBox(width: 8),
                    // اسم الشخص
                    Text(
                      widget.insight.authorName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),

                    // أيقونة الحفظ (تتغير عند الضغط عليها)
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: Icon(
                        widget.insight.isSaved
                            ? Icons.bookmark
                            : Icons.bookmark_border_outlined,
                        size: 18,
                        color: widget.insight.isSaved
                            ? const Color(0xFF53B1C7)
                            : Colors.black54,
                      ),
                      onPressed: () {
                        setState(() {
                          widget.insight.isSaved = !widget.insight.isSaved;
                        });
                      },
                    ),
                    const SizedBox(width: 12),

                    // أيقونة التلات نقط
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: const Icon(
                        Icons.more_horiz,
                        size: 20,
                        color: Colors.black54,
                      ),
                      onPressed: () {
                        // أكشن القائمة الفرعية
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
