import 'package:flutter/material.dart';

class JobOptionsMenu extends StatelessWidget {
  // هنا بنعرف الـ Callbacks عشان لما تضغطي على أي اختيار ينفذ أكشن معين في الكارد
  final VoidCallback? onReport;
  final VoidCallback? onSave;
  final VoidCallback? onShare;
  final VoidCallback? onDelete;

  const JobOptionsMenu({
    Key? key,
    this.onReport,
    this.onSave,
    this.onShare,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      // تظبيط شكل القائمة المنسدلة (الحواف الدائرية واللون الأبيض الناعم) نفس الصورة بالظبط
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: const Color(0xFFF8FAFC), // لون الخلفية الفاتحة الرايقة للقائمة
      elevation: 4,
      icon: const Icon(
        Icons.more_vert, // أيقونة التلت نقط الفوق بعض
        color: Colors.black54,
        size: 22,
      ),
      onSelected: (String value) {
        // تنفيذ الأكشن بناءً على الاختيار
        switch (value) {
          case 'Report':
            if (onReport != null) onReport!();
            break;
          case 'Save':
            if (onSave != null) onSave!();
            break;
          case 'Share':
            if (onShare != null) onShare!();
            break;
          case 'Delete':
            if (onDelete != null) onDelete!();
            break;
        }
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        _buildPopupMenuItem('Report', context),
        const PopupMenuDivider(
            height: 1), // الخط الفاصل الرمادي الخفيف بين العناصر
        _buildPopupMenuItem('Save', context),
        const PopupMenuDivider(height: 1),
        _buildPopupMenuItem('Share', context),
        const PopupMenuDivider(height: 1),
        _buildPopupMenuItem('Delete', context, isDelete: true),
      ],
    );
  }

  // ويجت صغيرة مخصصة لبناء كل عنصر جوه القائمة بتنسيق الخط والـ Padding بالملي
  PopupMenuItem<String> _buildPopupMenuItem(String value, BuildContext context,
      {bool isDelete = false}) {
    return PopupMenuItem<String>(
      value: value,
      height: 40, // ارتفاع متناسق لكل سطر
      child: Container(
        width: 100, // عرض مناسب ومحكوم للنص بالكامل
        alignment: Alignment.centerLeft,
        child: Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: isDelete
                ? Colors.redAccent
                : const Color(
                    0xFF4A4A4A), // تلوين الزرار الأخير لو تحبي أو خليه عادي
            fontFamily: 'Cairo',
          ),
        ),
      ),
    );
  }
}
