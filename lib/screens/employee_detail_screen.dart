import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employee_detail_controller.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';
import '../widgets/app_header.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/employee_avatar.dart';
import '../widgets/status_dot.dart';
import '../data/models/employee.dart';
import '../widgets/employee_badge.dart';
import '../widgets/employee_panel.dart';
import '../widgets/employee_field.dart';
import '../widgets/employee_detail_card.dart';
import 'employee_not_found_screen.dart';

class EmployeeDetailScreen extends StatelessWidget {
  const EmployeeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller is already registered via AppBindings; use Get.find
    final controller = Get.put(EmployeeDetailController());
    final isSmall = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: null,
      body: Obx(() {
        // ============================================================
        // ERROR STATE
        // ============================================================
        if (controller.errorMessage.isNotEmpty) {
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

        // ============================================================
        // LOADING STATE
        // ============================================================
        if (controller.isLoading.value) {
          return const Column(
            children: [
              AppHeader(),
              Expanded(child: LoadingWidget()),
            ],
          );
        }

        // ============================================================
        // NOT FOUND STATE
        // ============================================================
        if (controller.employee.value == null) {
          return const EmployeeNotFoundScreen();
        }

        // ============================================================
        // LOADED STATE
        // ============================================================
        final employee = controller.employee.value!;
        final isTenured = employee.isLongTenured;
        final reports = controller.directReports;
        final manager = controller.manager.value;
        final statusLabel = employee.isActive ? 'Active' : 'Inactive';

        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(), // ✅ FIXED
          slivers: [
            // App Header
            const SliverToBoxAdapter(child: AppHeader()),

            // Back Button
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingLarge,
                  vertical: AppDimensions.spacingMedium,
                ),
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        '←',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.mutedForeground,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacingSmall),
                      Text(
                        'Back to Directory',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Hero Section
            SliverToBoxAdapter(
              child: _buildHeroSection(
                context,
                employee,
                isTenured,
                statusLabel,
              ),
            ),

            // Main Content
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingLarge,
                vertical: AppDimensions.spacingMedium,
              ),
              sliver: SliverToBoxAdapter(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isLarge = constraints.maxWidth > 1024;
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Main Content (Left)
                        Expanded(
                          flex: 2,
                          child: _buildMainContent(
                            context,
                            employee,
                            reports,
                            isSmall,
                          ),
                        ),

                        if (isLarge)
                          const SizedBox(width: AppDimensions.spacing3XLarge),

                        // Sidebar (Right)
                        if (isLarge)
                          SizedBox(
                            width: 300,
                            child: _buildSidebar(context, employee, manager),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),

            // Bottom padding
            const SliverPadding(
              padding: EdgeInsets.only(bottom: AppDimensions.spacing4XLarge),
            ),
          ],
        );
      }),
    );
  }

  // ============================================================
  // HERO SECTION
  // ============================================================
  Widget _buildHeroSection(
    BuildContext context,
    Employee employee,
    bool isTenured,
    String statusLabel,
  ) {
    final isSmall = MediaQuery.of(context).size.width < 768;
    final statusColor = employee.isActive
        ? AppColors.tenure
        : AppColors.mutedForeground;

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.rule, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLarge,
        vertical: AppDimensions.spacing3XLarge,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 768;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ============================================================
              // LARGE AVATAR
              // ============================================================
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: employee.accentColor,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radius2XLarge,
                  ),
                ),
                child: Center(
                  child: Text(
                    employee.initials,
                    style: TextStyle(
                      fontFamily: AppTextStyles.fontSerif,
                      fontSize: 56,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink.withOpacity(0.8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: AppDimensions.spacing3XLarge),

              // ============================================================
              // EMPLOYEE INFO
              // ============================================================
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Employee ID
                    Text(
                      'EMPLOYEE ID · ${employee.employeeIdDisplay}',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontMono,
                        fontSize: 10,
                        letterSpacing: 2.0,
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingSmall),

                    // Name
                    Text(
                      employee.fullName,
                      style: isSmall
                          ? AppTextStyles.headlineMedium
                          : AppTextStyles.headlineLarge,
                    ),
                    const SizedBox(height: AppDimensions.spacingXSmall),

                    // Role
                    Text(
                      employee.designation ?? 'Employee',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.ink.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingMedium),

                    // Badges
                    Wrap(
                      spacing: AppDimensions.spacingSmall,
                      runSpacing: AppDimensions.spacingSmall,
                      children: [
                        if (employee.department != null)
                          EmployeeBadge(label: employee.department!),
                        EmployeeBadge(label: employee.location),
                        if (employee.employmentType != null)
                          EmployeeBadge(label: employee.employmentType!),
                        // Status Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.spacingSmall,
                            vertical: AppDimensions.spacingXSmall,
                          ),
                          decoration: BoxDecoration(
                            color: employee.isActive
                                ? AppColors.tenureSoft
                                : AppColors.muted.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusFull,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              StatusDot(status: employee.status),
                              const SizedBox(
                                width: AppDimensions.spacingXSmall,
                              ),
                              Text(
                                statusLabel,
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: employee.isActive
                                      ? AppColors.tenure
                                      : AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ============================================================
              // TENURE CARD (Right side - only on wide screens)
              // ============================================================
              if (isWide) ...[
                const SizedBox(width: AppDimensions.spacing3XLarge),
                SizedBox(
                  width: 220,
                  child: EmployeeDetailCard(
                    employee: employee,
                    isTenured: isTenured,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  // ============================================================
  // MAIN CONTENT
  // ============================================================
  Widget _buildMainContent(
    BuildContext context,
    Employee employee,
    List<Employee> reports,
    bool isSmall,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ============================================================
        // TENURE CARD (Mobile - shown only on small screens)
        // ============================================================
        if (isSmall) ...[
          EmployeeDetailCard(
            employee: employee,
            isTenured: employee.isLongTenured,
          ),
          const SizedBox(height: AppDimensions.spacing3XLarge),
        ],

        // ============================================================
        // PROFESSIONAL SUMMARY
        // ============================================================
        EmployeePanel(
          title: 'Professional Summary',
          child: Text(
            employee.bio ??
                'Experienced professional with a proven track record.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.ink.withOpacity(0.75),
              height: 1.6,
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.spacing3XLarge),

        // ============================================================
        // AREAS OF EXPERTISE
        // ============================================================
        EmployeePanel(
          title: 'Areas of Expertise',
          child: Wrap(
            spacing: AppDimensions.spacingSmall,
            runSpacing: AppDimensions.spacingSmall,
            children:
                (employee.skills.isNotEmpty
                        ? employee.skills
                        : ['Leadership', 'Strategic Planning'])
                    .map(
                      (skill) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spacingMedium,
                          vertical: AppDimensions.spacingXSmall,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.rule, width: 1),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusFull,
                          ),
                          color: AppColors.parchment.withOpacity(0.6),
                        ),
                        child: Text(
                          skill,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.ink.withOpacity(0.75),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
        ),

        // ============================================================
        // DIRECT REPORTS
        // ============================================================
        if (reports.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.spacing3XLarge),
          EmployeePanel(
            title: 'Direct Reports (${reports.length})',
            child: Column(
              children: reports.map((report) {
                return GestureDetector(
                  onTap: () {
                    Get.toNamed('/employees/${report.id}');
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.spacingMedium,
                      vertical: AppDimensions.spacingMedium,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AppColors.rule, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        EmployeeAvatar(
                          initials: report.initials,
                          accentColor: report.accentColor,
                          size: 36,
                        ),
                        const SizedBox(width: AppDimensions.spacingMedium),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                report.fullName,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                report.designation ?? 'Employee',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (report.isLongTenured)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.tenure,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }

  // ============================================================
  // SIDEBAR
  // ============================================================
  Widget _buildSidebar(
    BuildContext context,
    Employee employee,
    Employee? manager,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ============================================================
        // CONTACT INFORMATION
        // ============================================================
        EmployeePanel(
          title: 'Contact Information',
          child: Column(
            children: [
              EmployeeField(
                label: 'Email',
                child: InkWell(
                  onTap: () {
                    // Open email app - can be implemented with url_launcher
                  },
                  child: Text(
                    employee.email,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.tenure,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              EmployeeField(
                label: 'Phone',
                child: Text(
                  employee.phone ?? 'N/A',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              EmployeeField(
                label: 'Office',
                child: Text(employee.location, style: AppTextStyles.bodyMedium),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppDimensions.spacing3XLarge),

        // ============================================================
        // REPORTING LINE
        // ============================================================
        EmployeePanel(
          title: 'Reporting Line',
          child: manager != null
              ? GestureDetector(
                  onTap: () {
                    Get.toNamed('/employees/${manager.id}');
                  },
                  child: Row(
                    children: [
                      EmployeeAvatar(
                        initials: manager.initials,
                        accentColor: manager.accentColor,
                        size: 36,
                      ),
                      const SizedBox(width: AppDimensions.spacingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'REPORTS TO',
                              style: TextStyle(
                                fontFamily: AppTextStyles.fontMono,
                                fontSize: 9,
                                letterSpacing: 1.0,
                                color: AppColors.mutedForeground,
                              ),
                            ),
                            Text(
                              manager.fullName,
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              manager.designation ?? 'Employee',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              : Text(
                  'Reports directly to the Board.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
        ),
      ],
    );
  }
}