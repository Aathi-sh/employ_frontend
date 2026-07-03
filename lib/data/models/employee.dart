import 'package:flutter/material.dart';  // ← ADD THIS



class Employee {
 
  final int id;
  final String employeeCode;
  final String fullName;
  final String firstName;
  final String lastName;
  final String email;
  final String? phone;
  final String? department;
  final String? designation;
  final DateTime joiningDate;
  final bool isActive;
  final bool isVeteran;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  
  final String? bio;
  final List<String> skills;
  final String? manager;
  final String? employmentType;

  
  Employee({
    required this.id,
    required this.employeeCode,
    required this.fullName,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone,
    this.department,
    this.designation,
    required this.joiningDate,
    required this.isActive,
    required this.isVeteran,
    this.createdAt,
    this.updatedAt,
    this.bio,
    this.skills = const [],
    this.manager,
    this.employmentType,
  });

  
  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] ?? 0,
      employeeCode: json['employee_code'] ?? '',
      fullName: json['full_name'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      department: json['department'],
      designation: json['designation'],
      joiningDate: DateTime.parse(json['joining_date'] ?? DateTime.now().toIso8601String()),
      isActive: json['is_active'] ?? false,
      isVeteran: json['is_veteran'] ?? false,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      bio: json['bio'],
      skills: json['skills'] != null ? List<String>.from(json['skills']) : [],
      manager: json['manager'],
      employmentType: json['employment_type'],
    );
  }

 

  // --- Basic Info ---
  String get initials {
    if (firstName.isEmpty && lastName.isEmpty) return '?';
    return '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}';
  }

  String get location => 'Headquarters';

  // --- Status ---
  String get status => isActive ? 'active' : 'inactive';
  String get statusLabel => isActive ? 'Active' : 'Inactive';

  // --- Tenure ---
  double get yearsOfService {
    return DateTime.now().difference(joiningDate).inDays / 365.25;
  }

  bool get isLongTenured => isActive && yearsOfService >= 5;

  String get formattedTenure {
    final years = yearsOfService;
    if (years >= 1) {
      return '${years.floor()}Y ${((years % 1) * 12).floor()}M';
    }
    return '${(years * 12).floor()}M';
  }

  // --- Colors ---
  Color get accentColor {
    final colors = [
      const Color(0xFFD4A06A),
      const Color(0xFF6FA3A3),
      const Color(0xFF4A6FA5),
      const Color(0xFFC4A84A),
      const Color(0xFFA87A4A),
      const Color(0xFFD48A8A),
      const Color(0xFF8AB8A8),
      const Color(0xFFB8A8D4),
      const Color(0xFFD4B8A8),
      const Color(0xFFA8D4B8),
    ];
    final index = id % colors.length;
    return colors[index];
  }

  Color get statusColor => isActive ? const Color(0xFF6EBA7E) : const Color(0xFFB0A8A0);
  Color get statusBgColor => isActive ? const Color(0xFFE8F5EA) : const Color(0xFFF0EEEA);

  // --- Formatted Dates ---
  String get formattedJoinDate {
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return '${months[joiningDate.month - 1]} ${joiningDate.day}, ${joiningDate.year}';
  }

  String get shortJoinDate {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[joiningDate.month - 1]} ${joiningDate.year}';
  }

  String get employeeIdDisplay => 'EMP-${id.toString().padLeft(3, '0')}';
}