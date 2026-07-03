import 'package:flutter/material.dart';
import '../data/models/employee.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import 'employee_avatar.dart';

class DepartmentAvatarStack extends StatelessWidget {
  final List<Employee> employees;
  final int maxDisplay;

  const DepartmentAvatarStack({
    super.key,
    required this.employees,
    this.maxDisplay = 5,
  });

  @override
  Widget build(BuildContext context) {
    final displayEmployees = employees.take(maxDisplay).toList();
    final remainingCount = employees.length - maxDisplay;

    const double avatarSize = 32.0;
    const double overlap = 8.0;

    // Calculate total width: each avatar takes (avatarSize - overlap) space, except the last one
    final int displayCount = displayEmployees.length;
    final double totalWidth = displayCount > 0
        ? displayCount * (avatarSize - overlap) + overlap
        : 0;

    return SizedBox(
      width: totalWidth + (remainingCount > 0 ? avatarSize : 0),
      height: avatarSize,
      child: Stack(
        children: [
          // Display avatars
          ...displayEmployees.asMap().entries.map((entry) {
            final index = entry.key;
            final emp = entry.value;
            return Positioned(
              left: index * (avatarSize - overlap),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.paper, width: 2),
                  shape: BoxShape.circle,
                ),
                child: EmployeeAvatar(
                  initials: emp.initials,
                  accentColor: emp.accentColor,
                  size: avatarSize,
                ),
              ),
            );
          }),

          // "+N" badge if there are more employees
          if (remainingCount > 0)
            Positioned(
              left: displayCount * (avatarSize - overlap),
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  color: AppColors.ink.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.paper, width: 2),
                ),
                child: Center(
                  child: Text(
                    '+$remainingCount',
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontMono,
                      fontSize: 10,
                      color: AppColors.ink.withOpacity(0.6),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}