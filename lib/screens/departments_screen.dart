import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/departments_controller.dart';
import '../data/models/employee.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import '../widgets/app_header.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/department_card.dart';

class DepartmentsScreen extends StatelessWidget {
  const DepartmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DepartmentsController());
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final isTablet = width >= 600 && width < 1024;
    final isDesktop = width >= 1024;
    final crossAxisCount = isMobile ? 1 : 2;

    // 🚀 Higher childAspectRatio = shorter cards (less empty space)
    double aspectRatio;
    if (isMobile) {
      aspectRatio = 1.8; // Good for mobile
    } else if (isTablet) {
      aspectRatio = 1.6; // Slightly taller than desktop
    } else {
      aspectRatio = 2.4; // Desktop: much shorter to eliminate empty space
    }

    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: null,
      body: Obx(() {
        if (controller.status.value == ApiStatus.loading) {
          return const Column(
            children: [
              AppHeader(),
              Expanded(child: LoadingWidget()),
            ],
          );
        }

        if (controller.status.value == ApiStatus.error) {
          return Column(
            children: [
              const AppHeader(),
              Expanded(
                child: ErrorStateWidget(
                  message: controller.errorMessage.value,
                  onRetry: controller.refreshData,
                ),
              ),
            ],
          );
        }

        final departments = controller.departments;
        final totalEmployees = controller.totalEmployees;
        final maxHeadcount = controller.maxHeadcount;

        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(child: AppHeader()),
            SliverToBoxAdapter(child: _buildHeroSection(context)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingLarge,
                vertical: AppDimensions.spacingMedium,
              ),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: isMobile
                      ? AppDimensions.spacingSmall
                      : AppDimensions.spacingLarge,
                  mainAxisSpacing: isMobile
                      ? AppDimensions.spacingSmall
                      : AppDimensions.spacingLarge,
                  childAspectRatio: aspectRatio,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final dept = departments[index];
                  final employees = controller.cachedEmployees
                      .where((e) => e.department == dept.name)
                      .toList();

                  return DepartmentCard(
                    summary: dept,
                    employees: employees,
                    maxHeadcount: maxHeadcount,
                    totalCompanyEmployees: totalEmployees,
                  );
                }, childCount: departments.length),
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.only(bottom: AppDimensions.spacing4XLarge),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 768;

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.rule, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLarge,
        vertical: AppDimensions.spacing3XLarge,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ORGANIZATIONAL OVERVIEW',
            style: TextStyle(
              fontFamily: AppTextStyles.fontMono,
              fontSize: 10,
              letterSpacing: 2.0,
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Departments',
            style: isSmall
                ? AppTextStyles.headlineMedium
                : AppTextStyles.headlineLarge,
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          SizedBox(
            width: 600,
            child: Text(
              'A breakdown of Northwind by functional area. Each entry reports headcount, active status distribution, and the proportion of employees who have reached five or more years of continuous service.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.ink.withOpacity(0.7),
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
