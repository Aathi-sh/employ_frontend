import 'package:dio/dio.dart';
import '../services/api_client.dart';
import '../models/employee.dart';

class EmployeeRepository {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<Employee>> getEmployees({int perPage = 100}) async {
    try {
      final response = await _dio.get(
        '/employees',
        queryParameters: {'per_page': perPage},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        return data.map((json) => Employee.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load employees');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<Employee> getEmployeeById(int id) async {
    try {
      final response = await _dio.get('/employees/$id');

      if (response.statusCode == 200) {
        final employeeData = response.data['data'] ?? response.data;
        return Employee.fromJson(employeeData);
      } else {
        throw Exception('Employee not found');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('Employee not found');
      }
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}