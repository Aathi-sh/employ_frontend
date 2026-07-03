import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employee_controller.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import '../widgets/app_header.dart';
import '../widgets/employee_stats.dart';
import '../widgets/employee_filter_sidebar.dart';
import '../widgets/employee_row.dart';
import '../widgets/employee_footer.dart';
import '../data/models/employee.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/empty_widget.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  @override
  void initState() {
    super.initState();
    final deptParam = Get.parameters['dept'];
    if (deptParam != null && deptParam.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.find<EmployeeController>().setDepartment(deptParam);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EmployeeController>();
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1024;
    final isTablet = width >= 600 && width < 1024;
    final isMobile = width < 600;

    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: null,
      body: Obx(() {
        // ✅ FIX: Get filtered data INSIDE Obx
        final filteredEmployees = controller.filteredEmployees;
        final totalCount = controller.employees.length;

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

        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(), // ✅ FIXED
          slivers: [
            const SliverToBoxAdapter(child: AppHeader()),
            SliverToBoxAdapter(child: _buildHeroSection(context)),
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile
                    ? AppDimensions.spacingSmall
                    : AppDimensions.spacingLarge,
                vertical: AppDimensions.spacingMedium,
              ),
              sliver: SliverToBoxAdapter(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isDesktop || isTablet)
                          SizedBox(
                            width: isTablet ? 200 : 240,
                            child: const EmployeeFilterSidebar(),
                          ),
                        if (isDesktop || isTablet)
                          SizedBox(
                            width: isTablet
                                ? AppDimensions.spacing3XLarge
                                : AppDimensions.spacing4XLarge,
                          ),
                        Expanded(
                          child: _buildEmployeeList(
                            context,
                            filteredEmployees,
                            totalCount,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(child: EmployeeFooter()),
          ],
        );
      }),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final isSmall = width < 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile
                ? AppDimensions.spacingMedium
                : AppDimensions.spacingLarge,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'HUMAN RESOURCES · PEOPLE DIRECTORY',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontMono,
                        fontSize: isMobile ? 8 : 10,
                        letterSpacing: isMobile ? 1.0 : 2.0,
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    Text(
                      'Employee Directory',
                      style: isMobile
                          ? AppTextStyles.headlineSmall.copyWith(fontSize: 28)
                          : (isSmall
                              ? AppTextStyles.headlineMedium
                              : AppTextStyles.headlineLarge),
                    ),
                    const SizedBox(height: AppDimensions.spacingMedium),
                    SizedBox(
                      width: isMobile ? double.infinity : 600,
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.ink.withOpacity(0.6),
                            height: 1.6,
                            fontSize: isMobile ? 13 : 14,
                          ),
                          children: [
                            const TextSpan(
                              text:
                                  'A complete listing of Northwind personnel. Employees who have been actively employed for five or more consecutive years are marked with a ',
                            ),
                            WidgetSpan(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.tenureSoft,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: AppColors.tenure,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'tenure indicator',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.tenure,
                                        fontWeight: FontWeight.w600,
                                        fontSize: isMobile ? 12 : 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const TextSpan(
                              text: ' for recognition and reporting purposes.',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (!isMobile)
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppDimensions.spacingSmall,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed('/tenure');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacingLarge,
                        vertical: AppDimensions.spacingMedium,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.tenure, width: 1),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusSmall,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            isSmall ? 'Tenure Report' : 'View Tenure Report',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.tenure,
                              fontSize: isSmall ? 13 : 14,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.spacingSmall),
                          Text(
                            '→',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.tenure,
                              fontSize: isSmall ? 13 : 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.spacing3XLarge),
        const EmployeeStats(),
        const SizedBox(height: AppDimensions.spacingSmall),
      ],
    );
  }

  Widget _buildEmployeeList(
    BuildContext context,
    List<Employee> filteredEmployees,
    int totalCount,
  ) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final isSmall = width < 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Personnel Records',
              style: isSmall
                  ? AppTextStyles.headlineSmall
                  : AppTextStyles.headlineMedium,
            ),
            Row(
              children: [
                if (isMobile)
                  IconButton(
                    icon: Icon(
                      Icons.filter_list,
                      color: AppColors.ink,
                      size: 24,
                    ),
                    onPressed: () => _showFilterBottomSheet(context),
                    tooltip: 'Filter employees',
                  ),
                Text(
                  'Showing ${filteredEmployees.length} of $totalCount',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontMono,
                    fontSize: isMobile ? 9 : 10,
                    letterSpacing: isMobile ? 1.0 : 2.0,
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingMedium),
        Container(height: 1, color: AppColors.rule),
        const SizedBox(height: AppDimensions.spacingSmall),
        if (filteredEmployees.isEmpty)
          const EmptyWidget()
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredEmployees.length,
            separatorBuilder: (context, index) =>
                Container(height: 1, color: AppColors.rule),
            itemBuilder: (context, index) {
              return EmployeeRow(
                employee: filteredEmployees[index],
                index: index + 1,
              );
            },
          ),
      ],
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.paper,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.9,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(AppDimensions.spacingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.rule,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingLarge),
                  Text(
                    'Filters',
                    style: AppTextStyles.headlineSmall,
                  ),
                  const SizedBox(height: AppDimensions.spacingLarge),
                  const EmployeeFilterSidebar(),
                  const SizedBox(height: AppDimensions.spacingLarge),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.tenure,
                        foregroundColor: AppColors.paper,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppDimensions.spacingMedium,
                        ),
                      ),
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}