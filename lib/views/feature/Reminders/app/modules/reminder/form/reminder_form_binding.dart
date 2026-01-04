import 'package:get/get.dart';
import 'reminder_form_controller.dart';

class ReminderFormBinding extends Bindings {
  @override
  void dependencies() {
    
    Get.put(ReminderFormController());
  }
}
