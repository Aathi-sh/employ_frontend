import 'package:flutter/material.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import 'filter_pill.dart';

class FilterPillData {
  final String label;
  final String value;
  const FilterPillData({required this.label, required this.value});
}

class FilterGroup extends StatelessWidget {
  final String label;
  final List<FilterPillData> options;
  final String selectedValue;
  final ValueChanged<String> onChanged;

  const FilterGroup({
    super.key,
    required this.label,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontFamily: AppTextStyles.fontMono,
            fontSize: 10,
            letterSpacing: 2.0,
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingSmall),
        Wrap(
          spacing: AppDimensions.spacingXSmall,
          runSpacing: AppDimensions.spacingXSmall,
          children: options.map((option) {
            return FilterPill(
              label: option.label,
              isActive: selectedValue == option.value,
              onTap: () => onChanged(option.value),
            );
          }).toList(),
        ),
      ],
    );
  }
}