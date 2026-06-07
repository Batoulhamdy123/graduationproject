import 'package:flutter/material.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/Notification/NotificationModel.dart';
import 'package:graduationproject/widget/JobOptionsMenu.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onActionTap;

  const NotificationCard({
    Key? key,
    required this.notification,
    required this.onActionTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        // 🖤 تعديل: الخط الفاصل بقى أغمق (لونه أسود باهت ونظيف عشان يحدد الكوادر)
        border: Border(
          bottom: BorderSide(color: Color(0xFFCCCCCC), width: 1.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1️⃣ برواز اللوجو الدائري
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9FA),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFEAEAEA), width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.asset(
                notification.companyLogo,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 14), // مسافة مظبوطة بين اللوجو والكلام

          // 2️⃣ محتوى الإشعار الأساسي (اسم الشركة، الرسالة، والزرار)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم الشركة
                Text(
                  notification.companyName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 6),

                // نص الرسالة
                Text(
                  notification.message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF4A4E4F),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14), // مسافة متناسقة قبل الزرار

                // الزرار اللبني التفاعلي
                GestureDetector(
                  onTap: onActionTap,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF60ACBF), Color(0xFF53B1C7)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        notification.buttonText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8), // مسافة تفصل المحتوى عن الجزء اليمين

          // 3️⃣ 🌟 التعديل السحري: الجزء الأيمن (الوقت فوق أيقونة الـ More)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end, // محاذاة لليمين تماماً
            children: [
              // الوقت (فوق)
              Text(
                notification.time,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF4A4E4F),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(
                  height: 12), // مسافة عمودية مظبوطة تفصل بين الوقت والأيقونة

              // أيقونة التلات نقط (تحت)
              IconButton(
                icon: const Icon(Icons.more_vert,
                    color: Color(0xFF1E1E1E), size: 22),
                onPressed: () {
                  // استدعاء الكلاس الجديد مكان أيقونة التلت نقط القديمة:
                  JobOptionsMenu(
                    onReport: () {
                      print("Report Clicked!");
                      // هنا حطي الأكشن بتاع الـ Report
                    },
                    onSave: () {
                      print("Save Clicked!");
                      // هنا حطي الأكشن بتاع الـ Save
                    },
                    onShare: () {
                      print("Share Clicked!");
                      // هنا حطي الأكشن بتاع الـ Share
                    },
                    onDelete: () {
                      print("Delete Clicked!");
                      // هنا حطي الأكشن بتاع الـ Delete
                    },
                  );
                },
                padding: EdgeInsets.zero,
                constraints:
                    const BoxConstraints(), // بيشيل الـ Padding الافتراضي الكبير للـ IconButton
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
