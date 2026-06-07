import 'package:flutter/material.dart';
import 'CareerStrengthsModel.dart';

class NeededSkillCard extends StatelessWidget {
  final NeededSkillModel skill;

  const NeededSkillCard({Key? key, required this.skill}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            const Color(0xFFEDF6F8), // خلفية الكارد الداخلية الرمادية الخفيفة
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // اسم المهارة
              Expanded(
                child: Text(
                  skill.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              // الـ Tag الملون (High, Medium, Low) بحواف دائرية وشاشية شفافة خفيفة
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF6F8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: skill.tagColor.withOpacity(0.5)),
                ),
                child: Text(
                  skill.priorityText,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: skill.tagColor,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          // النص الفرعي للتوضيح
          Text(
            skill.subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(height: 12),
          // الـ Progress Bar الانسيابي المخصص
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: skill.progressValue,
              minHeight: 4,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(skill.progressColor),
            ),
          ),
        ],
      ),
    );
  }
}
