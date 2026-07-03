import 'package:get/get.dart';
import '../data/models/employee.dart';
import '../data/models/department_summary.dart';
import '../data/repositories/employee_repository.dart';

enum ApiStatus { initial, loading, loaded, error }

class DepartmentsController extends GetxController {
  final EmployeeRepository _repository = EmployeeRepository();

  final Rx<ApiStatus> status = ApiStatus.initial.obs;
  final RxList<DepartmentSummary> departments = <DepartmentSummary>[].obs;
  final RxString errorMessage = ''.obs;

  
  List<Employee> cachedEmployees = [];

  int get totalEmployees {
    int total = 0;
    for (var dept in departments) {
      total += dept.total;
    }
    return total;
  }

  int get maxHeadcount {
    if (departments.isEmpty) return 1;
    return departments.map((d) => d.total).reduce((a, b) => a > b ? a : b);
  }

  @override
  void onInit() {
    super.onInit();
    fetchDepartmentData();
  }

  Future<void> fetchDepartmentData() async {
    try {
      status.value = ApiStatus.loading;
      errorMessage.value = '';

      final employees = await _repository.getEmployees();
      cachedEmployees = employees;

      // Group employees by department
      final Map<String, List<Employee>> deptMap = {};
      for (var emp in employees) {
        final dept = emp.department ?? 'Unassigned';
        if (!deptMap.containsKey(dept)) {
          deptMap[dept] = [];
        }
        deptMap[dept]!.add(emp);
      }

      // Build department summaries
      final List<DepartmentSummary> summaryList = [];
      for (var entry in deptMap.entries) {
        final deptName = entry.key;
        final members = entry.value;

        final total = members.length;
        final active = members.where((e) => e.isActive).length;
        final tenured = members.where((e) => e.isLongTenured).length;

        final avgYears = total > 0
            ? members.fold(0.0, (sum, e) => sum + e.yearsOfService) / total
            : 0.0;

        final employeeIds = members.map((e) => e.id.toString()).toList();

        summaryList.add(
          DepartmentSummary(
            name: deptName,
            total: total,
            active: active,
            tenured: tenured,
            avgYears: avgYears,
            employeeIds: employeeIds,
          ),
        );
      }

      // Sort by total headcount descending
      summaryList.sort((a, b) => b.total.compareTo(a.total));

      departments.assignAll(summaryList);
      status.value = ApiStatus.loaded;
    } catch (e) {
      status.value = ApiStatus.error;
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      print('Error fetching departments: $e');
    }
  }

  void refreshData() {
    fetchDepartmentData();
  }

  List<Employee> getEmployeesForDepartment(String deptName) {
    return cachedEmployees.where((e) => e.department == deptName).toList();
  }
}