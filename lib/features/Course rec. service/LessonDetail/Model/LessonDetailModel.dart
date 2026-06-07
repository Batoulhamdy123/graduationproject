import 'CommentModel.dart';
import 'LessonVideoModel.dart';

class LessonDetailModel {
  final LessonVideoModel videoDetails;
  List<CommentModel> comments; // شيلنا final عشان اللستة تقبل الإضافة والتوسع

  LessonDetailModel({
    required this.videoDetails,
    required this.comments,
  });
}

// 📑 الداتا المؤقتة العادية اللى السكرين هتبدأ بيها
LessonDetailModel dummyLessonDetail = LessonDetailModel(
  videoDetails: LessonVideoModel(
    id: "00",
    title: "Intro to figma",
    courseTitle: "Figma",
    mindescription:
        "Learn to design and prototype interfaces \nefficiently in Figma",
    description:
        "Understanding the Importance and Profound Impact of User-Centered Design, will delve into the core philosophy that underpins effective UI/UX..",
    videoThumbnail: 'assets/Icons/figmaImage.png',
    rating: 4.9,
    timeAgo: "1 month ago",
    duration: "15 min",
    views: "1.5k views",
  ),
  comments: [
    CommentModel(
      userName: 'Radwa Sayed',
      text:
          'Fantastic course! Clear for beginners, great practical projects. Highly recommend',
      userAvatar: 'assets/images/user1.png',
    ),
    CommentModel(
      userName: 'Ahmed Reda',
      text: 'Enthusiastic instructor, helpful forum.',
      userAvatar: 'assets/images/user2.png',
    ),
    CommentModel(
      userName: 'Basmala Mohamed',
      text: '❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️❤️',
      userAvatar: 'assets/images/user3.png',
    ),
  ],
);
