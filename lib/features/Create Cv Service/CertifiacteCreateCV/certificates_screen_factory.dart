import 'package:flutter/material.dart';
import 'certificates_screen.dart';

class CertificatesScreenFactory extends StatefulWidget {
  const CertificatesScreenFactory({Key? key}) : super(key: key);

  @override
  State<CertificatesScreenFactory> createState() =>
      _CertificatesScreenFactoryState();
}

class _CertificatesScreenFactoryState extends State<CertificatesScreenFactory> {
  // 🕹️ إدارة الـ Controllers في مكان معزول عن الـ UI
  final TextEditingController certificateController = TextEditingController();
  final TextEditingController additionalInfoController =
      TextEditingController();

  @override
  void dispose() {
    certificateController.dispose();
    additionalInfoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CertificatesScreen(
      certificateController: certificateController,
      additionalInfoController: additionalInfoController,
      linkIconPath:
          'assets/Icons/linkIcon (2).png', // 🖼️ باصي مسار صورة الأيقونة بتاعتك هنا بالملي
      onDonePressed: () {
        // 🔌🔌 هنا مكان ربط الـ API بتاع الشهادات فوراً يابو الصحاب 🔌🔌
        print("--- Certificates API Triggered ---");
        print("Certificate: ${certificateController.text}");
        print("Additional Info: ${additionalInfoController.text}");
      },
    );
  }
}
