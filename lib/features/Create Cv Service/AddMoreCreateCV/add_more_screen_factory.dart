import 'package:flutter/material.dart';
import 'add_more_screen.dart';

class AddMoreScreenFactory extends StatefulWidget {
  const AddMoreScreenFactory({Key? key}) : super(key: key);

  @override
  State<AddMoreScreenFactory> createState() => _AddMoreScreenFactoryState();
}

class _AddMoreScreenFactoryState extends State<AddMoreScreenFactory> {
  // 🕹️ تعريف الـ Controllers هنا عشان نعزل الـ Logic عن الـ UI تماماً
  final TextEditingController sectionTitleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    sectionTitleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AddMoreScreen(
      sectionTitleController: sectionTitleController,
      descriptionController: descriptionController,
      onDonePressed: () {
        // 🔌 مكان الـ API فاضي وجاهز تماماً زي ما طلبتِ يابو الصحاب بدون أي دوال داخلية
        // تقدري هنا فوراً تربطي الـ Bloc أو الـ HTTP Request بتاعك
      },
    );
  }
}
