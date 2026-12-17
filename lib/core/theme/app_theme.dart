// import 'package:flutter/material.dart';
// import '../constants/app_colors.dart';

// class AppTheme {
//   static ThemeData lightTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.light,
//     scaffoldBackgroundColor: AppColors.background,
//     primaryColor: AppColors.primary,
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: AppColors.primary,
//       brightness: Brightness.light,
//       primary: AppColors.primary,
//       surface: AppColors.surface,
//     ),
//     appBarTheme: const AppBarTheme(
//       centerTitle: false,
//       elevation: 0,
//       scrolledUnderElevation: 0,
//       backgroundColor: AppColors.white,
//       foregroundColor: AppColors.textPrimary,
//       surfaceTintColor: Colors.transparent,
//       titleTextStyle: TextStyle(
//         color: AppColors.textPrimary,
//         fontSize: 19,
//         fontWeight: FontWeight.w700,
//       ),
//     ),
//     cardTheme: CardThemeData(
//       color: AppColors.white,
//       elevation: 0,
//       margin: EdgeInsets.zero,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(18),
//         side: const BorderSide(color: AppColors.border),
//       ),
//     ),
//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: const Color(0xFFFAFCFF),
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
//       hintStyle: const TextStyle(color: AppColors.textSecondary),
//       labelStyle: const TextStyle(color: AppColors.textSecondary),
//       prefixIconColor: AppColors.primary,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: AppColors.border),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: AppColors.border),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
//       ),
//     ),
//     navigationBarTheme: NavigationBarThemeData(
//       backgroundColor: AppColors.white,
//       indicatorColor: AppColors.lightBlue,
//       elevation: 8,
//       height: 70,
//       labelTextStyle: WidgetStateProperty.resolveWith((states) {
//         final selected = states.contains(WidgetState.selected);
//         return TextStyle(
//           fontSize: 11,
//           fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
//           color: selected ? AppColors.primary : AppColors.textSecondary,
//         );
//       }),
//       iconTheme: WidgetStateProperty.resolveWith((states) {
//         final selected = states.contains(WidgetState.selected);
//         return IconThemeData(
//           color: selected ? AppColors.primary : AppColors.textSecondary,
//           size: 23,
//         );
//       }),
//     ),
//     floatingActionButtonTheme: const FloatingActionButtonThemeData(
//       backgroundColor: AppColors.primary,
//       foregroundColor: Colors.white,
//     ),
//     filledButtonTheme: FilledButtonThemeData(
//       style: FilledButton.styleFrom(
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//       ),
//     ),
//     textTheme: const TextTheme(
//       headlineMedium: TextStyle(
//         color: AppColors.textPrimary,
//         fontWeight: FontWeight.w700,
//       ),
//       titleLarge: TextStyle(
//         color: AppColors.textPrimary,
//         fontWeight: FontWeight.w700,
//       ),
//       titleMedium: TextStyle(
//         color: AppColors.textPrimary,
//         fontWeight: FontWeight.w700,
//       ),
//       bodyLarge: TextStyle(color: AppColors.textPrimary),
//       bodyMedium: TextStyle(color: AppColors.textSecondary),
//       bodySmall: TextStyle(color: AppColors.textSecondary),
//     ),
//   );
// }
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: color),
        );
    const line = Color(0xFFE5E7EB);

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, primary: AppColors.primary, surface: Colors.white),
      scaffoldBackgroundColor: const Color(0xFFF6F7F9),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
        shape: Border(bottom: BorderSide(color: line)),
        titleTextStyle: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: line)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: border(line),
        enabledBorder: border(line),
        focusedBorder: border(AppColors.primary),
        errorBorder: border(AppColors.error),
        focusedErrorBorder: border(AppColors.error),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
    );
  }
}
