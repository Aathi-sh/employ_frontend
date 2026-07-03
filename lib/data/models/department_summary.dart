class DepartmentSummary {
  final String name;
  final int total;
  final int active;
  final int tenured;
  final double avgYears;
  final List<String> employeeIds;

  DepartmentSummary({
    required this.name,
    required this.total,
    required this.active,
    required this.tenured,
    required this.avgYears,
    required this.employeeIds,
  });

  // Clamped percentages to prevent negative values or values > 100%
  double get activePercentage {
    return total > 0 ? ((active / total) * 100).clamp(0.0, 100.0) : 0.0;
  }

  double get tenuredPercentage {
    return total > 0 ? ((tenured / total) * 100).clamp(0.0, 100.0) : 0.0;
  }
}