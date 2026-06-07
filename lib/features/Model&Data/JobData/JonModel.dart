import 'package:flutter/material.dart';

class JobModel {
  final String companyName;
  final String companyLogo;
  final Color fallbackColor;
  final String jobTitle;
  final String location;
  final String timeAgo;
  final String matchPercentage;

  JobModel({
    required this.companyName,
    required this.companyLogo,
    required this.fallbackColor,
    required this.jobTitle,
    required this.location,
    required this.timeAgo,
    required this.matchPercentage,
  });

  // 🔥 داتا مؤقتة لصفحة الـ Jobs الأساسية
  static List<JobModel> dummyJobs = [
    JobModel(
      companyName: 'EARTH 2.0',
      companyLogo: 'assets/images/earthimage.png',
      fallbackColor: const Color(0xFFE8F5E9),
      jobTitle: 'UI/UX Designer',
      location: 'Giza, Egypt (Remote)',
      timeAgo: '1 day ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '98% Match',
    ),
  ];

  // 🔥 داتا مؤقتة تانية خالص لصفحة الـ Top Jobs Matches (بنسب مختلفة مثلاً)
  static List<JobModel> dummyTopJobs = [
    JobModel(
      companyName: 'EARTH 2.0',
      companyLogo: 'assets/images/earthimage.png',
      fallbackColor: const Color(0xFFE8F5E9),
      jobTitle: 'UI/UX Designer',
      location: 'Giza, Egypt (Remote)',
      timeAgo: '1 day ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '97% Match',
    ),
  ];
  static List<JobModel> dummyAllJobs = [
    JobModel(
      companyName: 'EARTH 2.0',
      companyLogo: 'assets/images/earthimage.png',
      fallbackColor: const Color(0xFFE8F5E9),
      jobTitle: 'UI/UX Designer',
      location: 'Giza, Egypt (Remote)',
      timeAgo: '1 day ago',
      matchPercentage: '98% Match',
    ),
    JobModel(
      companyName: 'Fox HUP',
      companyLogo: 'assets/images/foxImage.png',
      fallbackColor: const Color(0xFFFFF3E0),
      jobTitle: 'UI/UX Designer',
      location: 'Cairo, Egypt (Hybrid)',
      timeAgo: '4 days ago',
      matchPercentage: '97% Match',
    ),
  ];

  // 2. قائمة Viewed
  static List<JobModel> dummyViewedJobs = [
    JobModel(
      companyName: 'Acme',
      companyLogo: 'assets/images/earthimage.png', // غيري المسار حسب صورك
      fallbackColor: const Color(0xFFECEFF1),
      jobTitle: 'UX Designer',
      location: 'Giza, Egypt (On-site)',
      timeAgo: '6 days ago',
      matchPercentage: '95% Match',
    ),
    JobModel(
      companyName: 'Kanba',
      companyLogo: 'assets/images/earthimage.png',
      fallbackColor: const Color(0xFFF3E5F5),
      jobTitle: 'UI/UX Developer',
      location: 'Giza, Egypt (Hybrid)',
      timeAgo: '1 week ago',
      matchPercentage: '94% Match',
    ),
  ];

  // 3. قائمة Applied
  static List<JobModel> dummyAppliedJobs = [
    JobModel(
      companyName: 'ASGRADIA',
      companyLogo: 'assets/images/earthimage.png',
      fallbackColor: const Color(0xFFFFFDE7),
      jobTitle: 'UI Designer',
      location: 'Cairo, Egypt (On-site)',
      timeAgo: '5 days ago',
      matchPercentage: '96% Match',
    ),
  ];

  // 4. قائمة Saved
  static List<JobModel> dummySavedJobs = [
    JobModel(
      companyName: 'Ideaa',
      companyLogo: 'assets/images/earthimage.png',
      fallbackColor: const Color(0xFFE1F5FE),
      jobTitle: 'UX Researcher',
      location: 'Alexandria, Egypt (Remote)',
      timeAgo: '1 week ago',
      matchPercentage: '93% Match',
    ),
  ];
}
