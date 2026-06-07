class LessonVideoModel {
  final String id;
  final String title;
  final String courseTitle;
  final String description;
  final String videoThumbnail;
  final double rating;
  final String timeAgo;
  final String duration;
  final String views;
  final String mindescription;

  LessonVideoModel({
    required this.id,
    required this.title,
    required this.courseTitle,
    required this.description,
    required this.videoThumbnail,
    required this.rating,
    required this.timeAgo,
    required this.duration,
    required this.views,
    required this.mindescription,
  });

  // // جاهز للربط مع الـ API لاحقاً
  // factory LessonVideoModel.fromJson(Map<String, dynamic> json) {
  //   return LessonVideoModel(
  //     id: json['id'] ?? '',
  //     title: json['title'] ?? '',
  //     courseTitle: json['courseTitle'] ?? '',
  //     description: json['description'] ?? '',
  //     videoThumbnail: json['videoThumbnail'] ?? '',
  //     rating: (json['rating'] ?? 0.0).toDouble(),
  //     timeAgo: json['timeAgo'] ?? '',
  //     duration: json['duration'] ?? '',
  //     views: json['views'] ?? '',
  //   );
  // }
}
