import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class EmployeeField extends StatelessWidget {
  final String label;
  final Widget child;

  const EmployeeField({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              fontFamily: AppTextStyles.fontMono,
              fontSize: 10,
              letterSpacing: 1.0,
              color: AppColors.mutedForeground,
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
