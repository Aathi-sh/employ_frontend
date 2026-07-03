import 'package:get/get.dart';
import '../data/models/employee.dart';
import '../data/repositories/employee_repository.dart';

enum ApiStatus { initial, loading, loaded, error }

class EmployeeController extends GetxController {
  final EmployeeRepository _repository = EmployeeRepository();

  // ============================================================
  // REACTIVE VARIABLES
  // ============================================================
  final Rx<ApiStatus> status = ApiStatus.initial.obs;
  final RxList<Employee> employees = <Employee>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedDepartment = 'All'.obs;
  final RxString statusFilter = 'all'.obs;
  final RxString sortBy = 'tenure'.obs;
  final RxBool tenuredOnly = false.obs;
  final RxString errorMessage = ''.obs;  // <-- ADDED

  
  List<Employee> get filteredEmployees {
    var list = employees.toList();

    
    if (selectedDepartment.value != 'All') {
      list = list
          .where((e) => e.department == selectedDepartment.value)
          .toList();
    }

    // Status filter
    if (statusFilter.value != 'all') {
      list = list.where((e) => e.status == statusFilter.value).toList();
    }

    // Tenured only filter
    if (tenuredOnly.value) {
      list = list.where((e) => e.isLongTenured).toList();
    }

   
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isNotEmpty) {
      list = list
          .where(
            (e) =>
                e.fullName.toLowerCase().contains(query) ||
                (e.designation?.toLowerCase().contains(query) ?? false) ||
                (e.department?.toLowerCase().contains(query) ?? false) ||
                e.email.toLowerCase().contains(query),
          )
          .toList();
    }

    // Sorting
    list.sort((a, b) {
      switch (sortBy.value) {
        case 'name':
          return a.fullName.compareTo(b.fullName);
        case 'department':
          return (a.department ?? '').compareTo(b.department ?? '');
        case 'tenure':
        default:
          return b.yearsOfService.compareTo(a.yearsOfService);
      }
    });

    return list;
  }

  
  List<String> get departments {
    final depts = employees
        .where((e) => e.department != null && e.department!.isNotEmpty)
        .map((e) => e.department!)
        .toSet()
        .toList();
    depts.sort();
    return ['All', ...depts];
  }

  // ============================================================
  // GETTERS - STATS
  // ============================================================
  Map<String, dynamic> get stats {
    final total = employees.length;
    final active = employees.where((e) => e.isActive).length;
    final tenured = employees.where((e) => e.isLongTenured).length;
    final avg = total > 0
        ? employees.fold(0.0, (sum, e) => sum + e.yearsOfService) / total
        : 0.0;

    return {'total': total, 'active': active, 'tenured': tenured, 'avg': avg};
  }

  // ============================================================
  // FETCH EMPLOYEES FROM API
  // ============================================================
  Future<void> fetchEmployees() async {
    try {
      status.value = ApiStatus.loading;
      errorMessage.value = '';  // <-- ADDED
      final data = await _repository.getEmployees();
      employees.assignAll(data);
      status.value = ApiStatus.loaded;
    } catch (e) {
      status.value = ApiStatus.error;
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');  // <-- ADDED
      print('Error fetching employees: $e');
    }
  }

  
  void setSearchQuery(String query) {
    searchQuery.value = query;
  }

  void setDepartment(String dept) {
    selectedDepartment.value = dept;
  }

  void setStatusFilter(String status) {
    statusFilter.value = status;
  }

  void setSortBy(String sort) {
    sortBy.value = sort;
  }

  void toggleTenuredOnly() {
    tenuredOnly.toggle();
  }

  void refreshData() {
    fetchEmployees();
  }

  
  @override
  void onInit() {
    super.onInit();
    fetchEmployees();
  }
}