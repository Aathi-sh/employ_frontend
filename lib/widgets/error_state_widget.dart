import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class ErrorStateWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorStateWidget({
    super.key,
    this.message = 'Something went wrong',
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: AppColors.destructive),
          const SizedBox(height: AppDimensions.spacingLarge),
          Text(
            message,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.mutedForeground,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.spacingLarge),
          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.tenure,
              foregroundColor: AppColors.paper,
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}