import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class EmployeePanel extends StatelessWidget {
  final String title;
  final Widget child;

  const EmployeePanel({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.rule, width: 1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        color: AppColors.paper,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spacingXLarge,
              vertical: AppDimensions.spacingMedium,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.rule, width: 1),
              ),
            ),
            child: Text(
              title.toUpperCase(),
              style: TextStyle(
                fontFamily: AppTextStyles.fontMono,
                fontSize: 10,
                letterSpacing: 2.0,
                color: AppColors.mutedForeground,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacingXLarge),
            child: child,
          ),
        ],
      ),
    );
  }
}
