import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../core/styles/app_colors.dart';
import '../core/styles/app_text_styles.dart';
import '../core/constants/app_dimensions.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Get.find<AppController>();
    final isSmall = MediaQuery.of(context).size.width < 600;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.paper.withOpacity(0.9),
        border: const Border(
          bottom: BorderSide(color: AppColors.rule, width: 1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingMedium,
          vertical: AppDimensions.spacingXSmall,
        ),
        child: SizedBox(
          height: isSmall ? 50 : AppDimensions.headerHeight,
          child: Row(
            children: [
              // Logo
              _buildLogo(isSmall),
              const Spacer(),
              // Navigation (Scrollable on mobile)
              _buildNavigation(appController, isSmall),
              const Spacer(),
              // Right Section (Hidden on very small screens)
              if (!isSmall) _buildRightSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(bool isSmall) {
    return GestureDetector(
      onTap: () {
        Get.offAllNamed('/employees');
        Get.find<AppController>().changeRoute('/employees');
      },
      child: isSmall
          ? Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.ink,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusSmall,
                ),
              ),
              child: const Center(
                child: Text(
                  'N',
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontSerif,
                    fontSize: 18,
                    color: AppColors.paper,
                    height: 1,
                  ),
                ),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusSmall,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'N',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontSerif,
                        fontSize: 18,
                        color: AppColors.paper,
                        height: 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Northwind',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontSerif,
                        fontSize: 16,
                        height: 1.2,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'People Platform',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontMono,
                        fontSize: 9,
                        height: 1.2,
                        letterSpacing: 1.8,
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildNavigation(AppController appController, bool isSmall) {
    final navItems = [
      {'path': '/employees', 'label': 'Directory'},
      {'path': '/tenure', 'label': 'Tenure'},
      {'path': '/departments', 'label': 'Depts'},
    ];

    return Obx(() {
      return isSmall
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: navItems.map((item) {
                  final isActive = appController.currentRoute.value ==
                      item['path'];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: GestureDetector(
                      onTap: () {
                        Get.toNamed(item['path']!);
                        appController.changeRoute(item['path']!);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spacingSmall,
                          vertical: AppDimensions.spacingXSmall,
                        ),
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.ink : Colors.transparent,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusSmall,
                          ),
                        ),
                        child: Text(
                          item['label']!,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isActive
                                ? AppColors.paper
                                : AppColors.ink.withOpacity(0.7),
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: navItems.map((item) {
                final isActive = appController.currentRoute.value ==
                    item['path'];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(item['path']!);
                      appController.changeRoute(item['path']!);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacingMedium,
                        vertical: AppDimensions.spacingSmall,
                      ),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.ink : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusSmall,
                        ),
                      ),
                      child: Text(
                        item['label']!,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isActive
                              ? AppColors.paper
                              : AppColors.ink.withOpacity(0.7),
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
    });
  }

  Widget _buildRightSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'HR Admin',
          style: TextStyle(
            fontFamily: AppTextStyles.fontMono,
            fontSize: 10,
            letterSpacing: 2.0,
            color: AppColors.mutedForeground,
            height: 1,
          ),
        ),
        const SizedBox(width: AppDimensions.spacingMedium),
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 180, 220, 180),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Text(
              'AD',
              style: TextStyle(
                fontFamily: AppTextStyles.fontSerif,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}