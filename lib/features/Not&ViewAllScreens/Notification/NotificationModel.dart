class NotificationModel {
  final String id;
  final String companyName;
  final String companyLogo; // مسار الصورة أو الـ URL
  final String message;
  final String time;
  final String buttonText;
  final String actionType; // عشان تحددي الضغطة هتعمل إيه (Apply, Update, View)

  NotificationModel({
    required this.id,
    required this.companyName,
    required this.companyLogo,
    required this.message,
    required this.time,
    required this.buttonText,
    required this.actionType,
  });

  // الـ Factory ده جاهز أول ما تربطي الـ API عشان يحول الـ JSON لـ Object فوراً
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      companyName: json['company_name'] ?? '',
      companyLogo: json['company_logo'] ?? '',
      message: json['message'] ?? '',
      time: json['time'] ?? '',
      buttonText: json['button_text'] ?? 'Apply Now',
      actionType: json['action_type'] ?? 'apply',
    );
  }
}
