import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/employee.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import 'employee_avatar.dart';
import 'status_dot.dart';

class EmployeeRow extends StatelessWidget {
  final Employee employee;
  final int index;

  const EmployeeRow({
    super.key,
    required this.employee,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final isTenured = employee.isLongTenured;
    final isSmall = MediaQuery.of(context).size.width < 600;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.rule, width: 1),
        ),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to employee detail with the correct ID
          Get.toNamed('/employees/${employee.id}');
        },
        hoverColor: AppColors.parchment.withOpacity(0.6),
        splashColor: AppColors.tenureSoft.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingXSmall,
            vertical: AppDimensions.spacingMedium,
          ),
          child: Row(
            children: [
              // Tenure indicator bar
              if (isTenured)
                Container(
                  width: 3,
                  height: isSmall ? 24 : 32,
                  decoration: BoxDecoration(
                    color: AppColors.tenure,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(4),
                      bottomRight: Radius.circular(4),
                    ),
                  ),
                )
              else
                const SizedBox(width: 3),

              const SizedBox(width: AppDimensions.spacingSmall),

              // Index number (hidden on very small screens)
              if (!isSmall)
                SizedBox(
                  width: 28,
                  child: Text(
                    index.toString().padLeft(2, '0'),
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontMono,
                      fontSize: 11,
                      color: AppColors.mutedForeground.withOpacity(0.4),
                    ),
                  ),
                ),

              if (!isSmall) const SizedBox(width: AppDimensions.spacingSmall),

              // Avatar (smaller on mobile)
              EmployeeAvatar(
                initials: employee.initials,
                accentColor: employee.accentColor,
                size: isSmall ? 32 : 44,
              ),

              const SizedBox(width: AppDimensions.spacingSmall),

              // Name & Role
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppDimensions.spacingXSmall,
                      runSpacing: 2,
                      children: [
                        Text(
                          employee.fullName,
                          style: TextStyle(
                            fontFamily: AppTextStyles.fontSerif,
                            fontSize: isSmall ? 14 : 18,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: AppColors.ink,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        // Tenure Badge (compact on mobile)
                        if (isTenured)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.spacingXSmall,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.tenureSoft,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusFull,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 4,
                                  height: 4,
                                  decoration: const BoxDecoration(
                                    color: AppColors.tenure,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  '${employee.yearsOfService.floor()}Y',
                                  style: TextStyle(
                                    fontFamily: AppTextStyles.fontMono,
                                    fontSize: isSmall ? 8 : 10,
                                    letterSpacing: 0.5,
                                    color: AppColors.tenure,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    Text(
                      employee.designation ?? 'Employee',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.mutedForeground,
                        fontSize: isSmall ? 11 : 12,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppDimensions.spacingSmall),

              // Tenure display (compact on mobile)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    employee.formattedTenure,
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontSerif,
                      fontSize: isSmall ? 14 : 20,
                      fontWeight: FontWeight.w600,
                      height: 1,
                      color: isTenured ? AppColors.tenure : AppColors.ink,
                    ),
                  ),
                  if (!isSmall)
                    Text(
                      'Since ${employee.shortJoinDate}',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontMono,
                        fontSize: 10,
                        letterSpacing: 1.0,
                        color: AppColors.mutedForeground.withOpacity(0.4),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}