import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/employee.dart';
import '../data/models/department_summary.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import 'department_bar.dart';
import 'department_avatar_stack.dart';

class DepartmentCard extends StatelessWidget {
  final DepartmentSummary summary;
  final List<Employee> employees;
  final int maxHeadcount;
  final int totalCompanyEmployees;

  const DepartmentCard({
    super.key,
    required this.summary,
    required this.employees,
    required this.maxHeadcount,
    required this.totalCompanyEmployees,
  });

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    final isMobile = MediaQuery.of(context).size.width < 400;

    // Clamp percentages
    final activePct = summary.activePercentage.clamp(0.0, 100.0);
    final tenuredPct = summary.tenuredPercentage.clamp(0.0, 100.0);
    final sharePct = totalCompanyEmployees > 0
        ? ((summary.total / totalCompanyEmployees) * 100).clamp(0.0, 100.0)
        : 0.0;

    // Minimal padding
    final double padH = isMobile ? 4 : (isSmall ? 6 : 8);
    final double padV = isMobile ? 2 : (isSmall ? 4 : 6);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.rule, width: 1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        color: AppColors.paper,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // ============================================================
          // HEADER
          // ============================================================
          Container(
            padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.rule, width: 1),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        summary.name,
                        style: isMobile
                            ? AppTextStyles.headlineSmall.copyWith(fontSize: 14)
                            : (isSmall
                                ? AppTextStyles.headlineSmall.copyWith(fontSize: 16)
                                : AppTextStyles.headlineSmall),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${summary.total} emp · ${summary.avgYears.toStringAsFixed(1)} yrs',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.mutedForeground,
                          fontSize: isMobile ? 8 : (isSmall ? 10 : 11),
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      summary.total.toString(),
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontSerif,
                        fontSize: isMobile ? 16 : (isSmall ? 18 : 24),
                        fontWeight: FontWeight.w600,
                        height: 1,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'HCNT',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontMono,
                        fontSize: isMobile ? 6 : (isSmall ? 7 : 8),
                        letterSpacing: 0.5,
                        color: AppColors.mutedForeground.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ============================================================
          // BARS
          // ============================================================
          Padding(
            padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
            child: Column(
              children: [
                DepartmentBar(
                  label: 'Active',
                  value: summary.active,
                  total: summary.total,
                  percentage: activePct,
                  color: const Color.fromARGB(255, 100, 130, 200),
                ),
                const SizedBox(height: 2),
                DepartmentBar(
                  label: 'Tenured',
                  value: summary.tenured,
                  total: summary.total,
                  percentage: tenuredPct,
                  color: AppColors.tenure,
                  accent: true,
                ),
                const SizedBox(height: 2),
                DepartmentBar(
                  label: 'Share',
                  value: summary.total,
                  total: totalCompanyEmployees,
                  percentage: sharePct,
                  color: AppColors.mutedForeground.withOpacity(0.5),
                  displayValue: '${sharePct.round()}%',
                ),
              ],
            ),
          ),

          // ============================================================
          // FOOTER
          // ============================================================
          Container(
            padding: EdgeInsets.symmetric(horizontal: padH, vertical: 2),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.rule, width: 1),
              ),
              color: AppColors.parchment.withOpacity(0.3),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DepartmentAvatarStack(
                  employees: employees,
                  maxDisplay: isMobile ? 2 : (isSmall ? 3 : 5),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/employees?dept=${Uri.encodeComponent(summary.name)}');
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isMobile ? 'View' : (isSmall ? 'View all' : 'View all in ${summary.name}'),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.mutedForeground,
                          fontSize: isMobile ? 9 : (isSmall ? 10 : 11),
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '→',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.mutedForeground,
                          fontSize: isMobile ? 9 : (isSmall ? 10 : 11),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}