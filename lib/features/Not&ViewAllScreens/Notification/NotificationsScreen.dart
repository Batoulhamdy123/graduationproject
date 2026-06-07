import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/features/MainScreen/customMainAppbar.dart'; // الـ Appbar الجاهز بتاعك
import 'package:graduationproject/features/Not&ViewAllScreens/Notification/NotificationCard.dart';
import 'package:graduationproject/features/Not&ViewAllScreens/Notification/NotificationModel.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 📊 الداتا المؤقتة (Dummy Data) بنفس ترتيب وشكل الديزاين بالظبط
    final List<NotificationModel> dummyNotifications = [
      NotificationModel(
        id: '1',
        companyName: 'Earth 2.0',
        companyLogo:
            'assets/images/earthimage.png', // حطي مسارات الصور الصح عندك
        message:
            'A Junior UI/UX Designer position at Earth20 matches 96% of your profile.',
        time: '1m',
        buttonText: 'Apply Now',
        actionType: 'apply',
      ),
      NotificationModel(
        id: '2',
        companyName: 'Career Craft',
        companyLogo: 'assets/images/earthimage.png',
        message:
            'Your CV is 70% complete. Updating your recent projects can increase your chances.',
        time: '14m',
        buttonText: 'Update CV',
        actionType: 'update',
      ),
      NotificationModel(
        id: '3',
        companyName: 'Idea',
        companyLogo: 'assets/images/authImage.png',
        message:
            'A Senior UI/UX Designer role at Ideaa aligns 88% with your profile skills.',
        time: '42m',
        buttonText: 'Apply Now',
        actionType: 'apply',
      ),
      NotificationModel(
        id: '4',
        companyName: 'Career Craft',
        companyLogo: 'assets/images/earthimage.png',
        message:
            'You are just one skill away from reaching Mid-Level UI/UX Designer benchmark.',
        time: '56m',
        buttonText: 'View Skill',
        actionType: 'view',
      ),
      NotificationModel(
        id: '5',
        companyName: 'Liva',
        companyLogo: 'assets/images/earthimage.png',
        message:
            'A new UI/UX Designer position at Liva matches 92% of your profile summary.',
        time: '1h',
        buttonText: 'Apply Now',
        actionType: 'apply',
      ),
    ];

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Notifications',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: SafeArea(
        child: dummyNotifications.isEmpty
            ? const Center(
                child: Text(
                  'No notifications yet',
                  style: TextStyle(color: Colors.black38, fontSize: 14),
                ),
              )
            : ListView.builder(
                itemCount: dummyNotifications.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = dummyNotifications[index];
                  return NotificationCard(
                    notification: item,
                    onActionTap: () {
                      // 🧠 هنا التعامل مع الضغطات؛ لما تربطي الـ API أو الـ AI
                      // هتقدري تفرقي بينهم بالـ actionType كدة:
                      if (item.actionType == 'apply') {
                        print('Navigate to Job Details ID: ${item.id}');
                      } else if (item.actionType == 'update') {
                        print('Navigate to CV Update Screen');
                      } else if (item.actionType == 'view') {
                        print('Open Skills Insights Sheet');
                      }
                    },
                  );
                },
              ),
      ),
    );
  }
}
