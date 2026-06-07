class CommentModel {
  final String userName;
  final String text;
  final String userAvatar;

  CommentModel({
    required this.userName,
    required this.text,
    required this.userAvatar,
  });

  // // جاهز للربط مع الـ API لاحقاً
  // factory CommentModel.fromJson(Map<String, dynamic> json) {
  //   return CommentModel(
  //     userName: json['userName'] ?? '',
  //     text: json['text'] ?? '',
  //     userAvatar: json['userAvatar'] ?? '',
  //   );
  // }
}
