import 'package:get/get.dart';

import '../controller/controller_service.dart';
import '../controller/isolate_controller.dart';
import '../controller/pro_heavy_task_controller.dart';

class binding_service extends Bindings{
  @override
  void dependencies() {
    Get.put(counter_controller());
    Get.put(HeavyTaskController());
    Get.put(pro_heavy_task_controller());
  }
}