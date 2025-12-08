import 'package:get/get.dart';

import '../controllers/profile_document_controller.dart';


class ProfileDocumentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileDocumentsController>(
      () => ProfileDocumentsController(),
    );
  }
}
