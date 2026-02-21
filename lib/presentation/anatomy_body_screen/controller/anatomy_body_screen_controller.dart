import 'package:anatomyapp/core/model/anatomy_body_model.dart';
import 'package:get/get.dart';
import '../../../core/services/svg_loader_service.dart';

class AnatomyController extends GetxController {
  var bodyParts = <BodyPart>[].obs;
  var selectedPart = Rxn<BodyPart>();

  Future<void> loadSvg() async {
    final parts = await SvgLoaderService.loadBodyParts('assets/images/svg/anatomy.svg');
    bodyParts.assignAll(parts);
  }

  void selectPart(BodyPart part) {
    selectedPart.value = part;
  }
}