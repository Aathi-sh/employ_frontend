import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/app_header.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class EmployeeNotFoundScreen extends StatelessWidget {
  const EmployeeNotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: null,
      body: Column(
        children: [
          const AppHeader(),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing3XLarge,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Employee Not Found',
                      style: AppTextStyles.headlineLarge,
                    ),
                    const SizedBox(height: AppDimensions.spacingMedium),
                    Text(
                      'The employee record you requested does not exist in the directory.',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.spacing3XLarge),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spacingXLarge,
                          vertical: AppDimensions.spacingMedium,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusSmall,
                          ),
                        ),
                        child: Text(
                          'Return to Directory',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.paper,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
