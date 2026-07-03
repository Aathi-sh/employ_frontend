import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employee_controller.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import 'filter_group.dart';
import 'filter_pill.dart';

class EmployeeFilterSidebar extends StatelessWidget {
  const EmployeeFilterSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure the controller is found; if not, it will throw an error.
    // Make sure you have called Get.put(EmployeeController()) once in your bindings.
    final controller = Get.find<EmployeeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ============================================================
        // SEARCH
        // ============================================================
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SEARCH',
              style: TextStyle(
                fontFamily: AppTextStyles.fontMono,
                fontSize: 10,
                letterSpacing: 2.0,
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            TextField(
              onChanged: controller.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Name, role, city, email…',
                hintStyle: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.ink.withOpacity(0.3),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppTextStyles.bodyMedium,
            ),
            Container(height: 1, color: AppColors.rule),
          ],
        ),

        const SizedBox(height: AppDimensions.spacing3XLarge),

        // ============================================================
        // DEPARTMENT FILTER
        // ============================================================
        Obx(() {
          final departments = controller.departments;
          return FilterGroup(
            label: 'Department',
            selectedValue: controller.selectedDepartment.value,
            onChanged: controller.setDepartment,
            options: departments.map((dept) {
              return FilterPillData(label: dept, value: dept);
            }).toList(),
          );
        }),

        const SizedBox(height: AppDimensions.spacing3XLarge),

        // ============================================================
        // STATUS FILTER
        // ============================================================
        Obx(() {
          return FilterGroup(
            label: 'Employment Status',
            selectedValue: controller.statusFilter.value,
            onChanged: controller.setStatusFilter,
            options: const [
              FilterPillData(label: 'All', value: 'all'),
              FilterPillData(label: 'Active', value: 'active'),
              FilterPillData(label: 'Inactive', value: 'inactive'),
            ],
          );
        }),

        const SizedBox(height: AppDimensions.spacing3XLarge),

        // ============================================================
        // SORT BY
        // ============================================================
        Obx(() {
          return FilterGroup(
            label: 'Sort By',
            selectedValue: controller.sortBy.value,
            onChanged: controller.setSortBy,
            options: const [
              FilterPillData(label: 'Years of Service', value: 'tenure'),
              FilterPillData(label: 'Name', value: 'name'),
              FilterPillData(label: 'Department', value: 'department'),
            ],
          );
        }),

        const SizedBox(height: AppDimensions.spacing3XLarge),

        // ============================================================
        // TENURED ONLY TOGGLE
        // ============================================================
        Obx(() {
          return GestureDetector(
            onTap: controller.toggleTenuredOnly,
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 20,
                  decoration: BoxDecoration(
                    color: controller.tenuredOnly.value
                        ? AppColors.tenure
                        : AppColors.paper,
                    border: Border.all(
                      color: controller.tenuredOnly.value
                          ? AppColors.tenure
                          : AppColors.rule,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: AnimatedAlign(
                    duration: const Duration(milliseconds: 200),
                    alignment: controller.tenuredOnly.value
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      width: 14,
                      height: 14,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingMedium),
                Text(
                  'Show tenured only',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.ink.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}