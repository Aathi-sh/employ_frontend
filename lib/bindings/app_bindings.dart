import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../controllers/employee_controller.dart';
import '../controllers/employee_detail_controller.dart';
import '../controllers/departments_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    
    Get.put(AppController(), permanent: true);
    
    
    Get.put(EmployeeController(), permanent: true);
    

    
    
    Get.put(DepartmentsController(), permanent: true);
  }
}