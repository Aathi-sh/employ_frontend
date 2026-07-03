import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class EmployeeFooter extends StatelessWidget {
  const EmployeeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    
    return Container(
      margin: const EdgeInsets.only(top: AppDimensions.spacing4XLarge),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLarge,
        vertical: AppDimensions.spacingMedium,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.rule, width: 1),
        ),
      ),
      child: isMobile
          ? Column(
              children: [
                Text(
                  'Northwind · People Platform',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontMono,
                    fontSize: 10,
                    letterSpacing: 2.0,
                    color: AppColors.mutedForeground.withOpacity(0.4),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.spacingXSmall),
                Text(
                  'Confidential — Internal Use Only',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontMono,
                    fontSize: 10,
                    letterSpacing: 2.0,
                    color: AppColors.mutedForeground.withOpacity(0.4),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Northwind · People Platform',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontMono,
                    fontSize: 10,
                    letterSpacing: 2.0,
                    color: AppColors.mutedForeground.withOpacity(0.4),
                  ),
                ),
                Text(
                  'Confidential — Internal Use Only',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontMono,
                    fontSize: 10,
                    letterSpacing: 2.0,
                    color: AppColors.mutedForeground.withOpacity(0.4),
                  ),
                ),
              ],
            ),
    );
  }
}