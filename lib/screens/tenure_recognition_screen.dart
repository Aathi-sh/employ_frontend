import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employee_controller.dart';
import '../data/models/employee.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import '../widgets/app_header.dart';
import '../widgets/employee_row.dart';
import '../widgets/employee_footer.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/empty_widget.dart';

class TenureRecognitionScreen extends StatelessWidget {
  const TenureRecognitionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EmployeeController>();

    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: null,
      body: Obx(() {
        final tenuredEmployees =
            controller.employees.where((e) => e.isLongTenured).toList();
        final totalTenured = tenuredEmployees.length;
        final avgTenure = totalTenured > 0
            ? tenuredEmployees.fold(0.0, (sum, e) => sum + e.yearsOfService) /
                totalTenured
            : 0.0;
        final longestTenure = totalTenured > 0
            ? tenuredEmployees.reduce((a, b) =>
                a.yearsOfService > b.yearsOfService ? a : b)
            : null;

        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(child: AppHeader()),
            SliverToBoxAdapter(
              child: _buildHeroSection(context, totalTenured, avgTenure),
            ),
            SliverToBoxAdapter(
              child: _buildStatsCards(
                context,
                totalTenured,
                avgTenure,
                longestTenure,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingLarge,
                vertical: AppDimensions.spacingMedium,
              ),
              sliver: SliverToBoxAdapter(
                child: _buildTenuredList(context, tenuredEmployees),
              ),
            ),
            const SliverToBoxAdapter(child: EmployeeFooter()),
          ],
        );
      }),
    );
  }

  Widget _buildHeroSection(BuildContext context, int total, double avg) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLarge,
        vertical: AppDimensions.spacing3XLarge,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.rule, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🏆 TENURE RECOGNITION',
            style: TextStyle(
              fontFamily: AppTextStyles.fontMono,
              fontSize: 10,
              letterSpacing: 2.0,
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            '5+ Years of Service',
            style: AppTextStyles.headlineLarge,
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          Text(
            'Recognizing ${total > 0 ? total : 'no'} employees who have served 5+ years with an average tenure of ${avg.toStringAsFixed(1)} years.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.ink.withOpacity(0.7),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(
    BuildContext context,
    int total,
    double avg,
    Employee? longest,
  ) {
    final isSmall = MediaQuery.of(context).size.width < 768;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLarge,
        vertical: AppDimensions.spacingMedium,
      ),
      child: Row(
        children: [
          _StatCard(
            label: 'Total Tenured',
            value: total.toString(),
            color: AppColors.tenure,
            isSmall: isSmall,
          ),
          _StatCard(
            label: 'Avg Tenure',
            value: '${avg.toStringAsFixed(1)} yrs',
            color: AppColors.ink,
            isSmall: isSmall,
          ),
          _StatCard(
            label: 'Longest Serving',
            value: longest != null
                ? '${longest.yearsOfService.floor()} yrs'
                : 'N/A',
            color: AppColors.tenure,
            isSmall: isSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildTenuredList(BuildContext context, List<Employee> employees) {
    if (employees.isEmpty) {
      return const EmptyWidget();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tenured Employees',
              style: AppTextStyles.headlineMedium,
            ),
            Text(
              'here ${employees.length} employ',
              style: TextStyle(
                fontFamily: AppTextStyles.fontMono,
                fontSize: 10,
                letterSpacing: 2.0,
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingMedium),
        Container(height: 1, color: AppColors.rule),
        const SizedBox(height: AppDimensions.spacingSmall),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: employees.length,
          separatorBuilder: (context, index) =>
              Container(height: 1, color: AppColors.rule),
          itemBuilder: (context, index) {
            return EmployeeRow(
              employee: employees[index],
              index: index + 1,
            );
          },
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final bool isSmall;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: AppDimensions.spacingMedium),
        padding: EdgeInsets.all(
          isSmall ? AppDimensions.spacingMedium : AppDimensions.spacingLarge,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.rule, width: 1),
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
          color: AppColors.paper,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: AppTextStyles.fontMono,
                fontSize: isSmall ? 9 : 11,
                letterSpacing: 1.0,
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingXSmall),
            Text(
              value,
              style: TextStyle(
                fontFamily: AppTextStyles.fontSerif,
                fontSize: isSmall ? 24 : 36,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}