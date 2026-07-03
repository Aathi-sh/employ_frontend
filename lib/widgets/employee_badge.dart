import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class EmployeeBadge extends StatelessWidget {
  final String label;

  const EmployeeBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingSmall,
        vertical: AppDimensions.spacingXSmall,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.rule, width: 1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        color: AppColors.parchment.withOpacity(0.6),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: AppColors.ink.withOpacity(0.75),
        ),
      ),
    );
  }
}
