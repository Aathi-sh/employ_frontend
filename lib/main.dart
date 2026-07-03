import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'bindings/app_bindings.dart';
import 'core/styles/app_colors.dart';
import 'core/styles/app_text_styles.dart';
import 'screens/employee_list_screen.dart';
import 'screens/employee_detail_screen.dart';
import 'screens/tenure_recognition_screen.dart';
import 'screens/departments_screen.dart';

void main() async {
  await dotenv.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Northwind - People Platform',
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        fontFamily: AppTextStyles.fontSans,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.card,
          error: AppColors.destructive,
          background: AppColors.background,
        ),
        textTheme: TextTheme(
          displayLarge: AppTextStyles.headlineLarge,
          displayMedium: AppTextStyles.headlineMedium,
          displaySmall: AppTextStyles.headlineSmall,
          bodyLarge: AppTextStyles.bodyLarge,
          bodyMedium: AppTextStyles.bodyMedium,
          bodySmall: AppTextStyles.bodySmall,
          labelLarge: AppTextStyles.labelLarge,
          labelSmall: AppTextStyles.labelSmall,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.paper,
          foregroundColor: AppColors.ink,
          elevation: 0,
          centerTitle: false,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialBinding: AppBindings(),
      initialRoute: '/employees',
      getPages: [
        GetPage(name: '/employees', page: () => const EmployeeListScreen()),
        GetPage(name: '/employees/:id', page: () => const EmployeeDetailScreen()),
        GetPage(name: '/tenure', page: () => const TenureRecognitionScreen()),
        GetPage(name: '/departments', page: () => const DepartmentsScreen()),
      ],
    );
  }
}