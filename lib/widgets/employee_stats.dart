import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employee_controller.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class EmployeeStats extends StatelessWidget {
  const EmployeeStats({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EmployeeController>();
    final isSmall = MediaQuery.of(context).size.width < 600;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLarge,
        vertical: AppDimensions.spacingMedium,
      ),
      decoration: BoxDecoration(
        color: AppColors.parchment.withOpacity(0.4),
        border: Border(
          top: BorderSide(color: AppColors.rule, width: 1),
          bottom: BorderSide(color: AppColors.rule, width: 1),
        ),
      ),
      child: Obx(() {
        final stats = controller.stats;
        
        if (isSmall) {
          // 2x2 Grid on Mobile
          return GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            crossAxisSpacing: AppDimensions.spacingLarge,
            mainAxisSpacing: AppDimensions.spacingMedium,
            children: [
              _StatItem(
                label: 'Total',
                value: stats['total'].toString(),
                isSmall: true,
                accent: false,
              ),
              _StatItem(
                label: 'Active',
                value: stats['active'].toString(),
                isSmall: true,
                accent: false,
              ),
              _StatItem(
                label: 'Tenured',
                value: stats['tenured'].toString(),
                isSmall: true,
                accent: true,
              ),
              _StatItem(
                label: 'Avg Tenure',
                value: '${(stats['avg'] as double).toStringAsFixed(1)} yrs',
                isSmall: true,
                accent: false,
              ),
            ],
          );
        }
        
        // Desktop: 4 in a row
        return Row(
          children: [
            _StatItem(
              label: 'Total Employees',
              value: stats['total'].toString(),
              isSmall: false,
              accent: false,
            ),
            _StatItem(
              label: 'Active',
              value: stats['active'].toString(),
              isSmall: false,
              accent: false,
            ),
            _StatItem(
              label: 'Tenured 5+ Years',
              value: stats['tenured'].toString(),
              isSmall: false,
              accent: true,
            ),
            _StatItem(
              label: 'Average Tenure',
              value: '${(stats['avg'] as double).toStringAsFixed(1)} yrs',
              isSmall: false,
              accent: false,
            ),
          ],
        );
      }),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final bool isSmall;
  final bool accent;

  const _StatItem({
    required this.label,
    required this.value,
    required this.isSmall,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontFamily: AppTextStyles.fontMono,
            fontSize: isSmall ? 8 : 10,
            letterSpacing: isSmall ? 1.0 : 2.0,
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontFamily: AppTextStyles.fontSerif,
            fontSize: isSmall ? 22 : 32,
            fontWeight: FontWeight.w600,
            height: 1,
            color: accent ? AppColors.tenure : AppColors.ink,
          ),
        ),
      ],
    );
  }
}