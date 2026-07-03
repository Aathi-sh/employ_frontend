import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class DepartmentBar extends StatelessWidget {
  final String label;
  final int value;
  final int total;
  final double percentage;
  final Color color;
  final bool accent;
  final String? displayValue;

  const DepartmentBar({
    super.key,
    required this.label,
    required this.value,
    required this.total,
    required this.percentage,
    required this.color,
    this.accent = false,
    this.displayValue,
  });

  @override
  Widget build(BuildContext context) {
    // Clamp percentage between 0 and 100 to prevent negative values
    final clampedPercentage = percentage.clamp(0.0, 100.0);
    final displayText = displayValue ?? '$value / $total';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.ink.withOpacity(0.7),
              ),
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: displayText,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: accent
                          ? AppColors.tenure
                          : AppColors.ink.withOpacity(0.6),
                      fontWeight: accent ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: ' ${clampedPercentage.round()}%',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.mutedForeground.withOpacity(0.4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        Container(
          height: 6,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.parchment,
            borderRadius: BorderRadius.circular(9999.0),
          ),
          child: FractionallySizedBox(
            widthFactor: clampedPercentage / 100,
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(9999.0),
              ),
            ),
          ),
        ),
      ],
    );
  }
}