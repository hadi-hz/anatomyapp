import 'package:anatomyapp/presentation/anatomy_body_screen/controller/anatomy_body_screen_controller.dart';
import 'package:anatomyapp/presentation/anatomy_body_screen/widgets/anatomy_body_viewer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AnatomyScreen extends StatelessWidget {
  final controller = Get.put(AnatomyController());

  AnatomyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadSvg();

    return Scaffold(backgroundColor: Colors.black,

      body: Column(


        children: [
          Expanded(
            child: Obx(() => AnatomyViewer(
              parts: controller.bodyParts,
              selectedId: controller.selectedPart.value?.id,
              onPartSelected: (id) {
                final part = controller.bodyParts.firstWhere((p) => p.id == id);
                controller.selectPart(part);
              },
            )),
          ),
          Obx(() => Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.blue,
            child: Text(
              controller.selectedPart.value?.name ?? 'هیچ عضوی انتخاب نشده',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          )),
        ],
      ),
    );
  }
}