import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import '../data/models/employee.dart';

class EmployeeDetailCard extends StatelessWidget {
  final Employee employee;
  final bool isTenured;

  const EmployeeDetailCard({
    super.key,
    required this.employee,
    required this.isTenured,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingXLarge),
      decoration: BoxDecoration(
        border: Border.all(
          color: isTenured ? AppColors.tenure.withOpacity(0.4) : AppColors.rule,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        color: isTenured
            ? AppColors.tenureSoft.withOpacity(0.6)
            : AppColors.parchment.withOpacity(0.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'YEARS OF SERVICE',
            style: TextStyle(
              fontFamily: AppTextStyles.fontMono,
              fontSize: 10,
              letterSpacing: 2.0,
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            employee.formattedTenure,
            style: TextStyle(
              fontFamily: AppTextStyles.fontSerif,
              fontSize: 48,
              fontWeight: FontWeight.w600,
              height: 1,
              color: isTenured ? AppColors.tenure : AppColors.ink,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Joined ${employee.formattedJoinDate}',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.ink.withOpacity(0.6),
            ),
          ),
          if (isTenured) ...[
            const SizedBox(height: AppDimensions.spacingMedium),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.tenure,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingXSmall),
                Text(
                  'Tenured Employee',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontMono,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: AppColors.tenure,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
