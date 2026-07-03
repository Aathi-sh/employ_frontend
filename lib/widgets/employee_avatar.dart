import 'package:flutter/material.dart';
import '../core/styles/app_text_styles.dart';
import '../core/styles/app_colors.dart';

class EmployeeAvatar extends StatelessWidget {
  final String initials;
  final Color accentColor;
  final double size;

  const EmployeeAvatar({
    super.key,
    required this.initials,
    required this.accentColor,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accentColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontFamily: AppTextStyles.fontSerif,
            fontSize: size * 0.4,
            fontWeight: FontWeight.w600,
            color: AppColors.ink.withOpacity(0.8),
          ),
        ),
      ),
    );
  }
}