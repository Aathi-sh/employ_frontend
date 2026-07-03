import 'package:get/get.dart';
import '../data/models/employee.dart';
import '../data/repositories/employee_repository.dart';

class EmployeeDetailController extends GetxController {
  final EmployeeRepository _repository = EmployeeRepository();

  
  final Rx<Employee?> employee = Rx<Employee?>(null);
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxList<Employee> directReports = <Employee>[].obs;
  final Rx<Employee?> manager = Rx<Employee?>(null);

  @override
  void onInit() {
    super.onInit();
    _parseAndFetchEmployee();
  }

  void _parseAndFetchEmployee() {
    final String? idParam = Get.parameters['id'];

    // Validate that the ID parameter exists
    if (idParam == null || idParam.isEmpty) {
      errorMessage.value = 'Employee ID not provided';
      isLoading.value = false;
      return;
    }

    // Try to parse the ID as an integer
    final int? id = int.tryParse(idParam);
    if (id == null) {
      errorMessage.value = 'Invalid employee ID format';
      isLoading.value = false;
      return;
    }

    
    fetchEmployeeDetail(id);
  }

  
  Future<void> fetchEmployeeDetail(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      
      final emp = await _repository.getEmployeeById(id);
      employee.value = emp;

      
      final allEmployees = await _repository.getEmployees();

      
      directReports.assignAll(
        allEmployees.where((e) => e.manager == emp.fullName).toList(),
      );

      
      if (emp.manager != null && emp.manager!.isNotEmpty) {
        manager.value = allEmployees.firstWhereOrNull(
          (e) => e.fullName == emp.manager,
        );
      } else {
        manager.value = null;
      }

      isLoading.value = false;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      isLoading.value = false;
    }
  }

 
  void refreshData() {
    if (employee.value != null) {
      fetchEmployeeDetail(employee.value!.id);
    } else {
      // If no employee is loaded, re-parse the ID
      _parseAndFetchEmployee();
    }
  }
}