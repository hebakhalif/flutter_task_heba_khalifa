import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontFamily: 'Cairo',
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textBlack,
    height: 1.5,
  );

  static const TextStyle body = TextStyle(
    fontFamily: 'Cairo',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textBlack,
    height: 1.5,
  );

  static const TextStyle small = TextStyle(
    fontFamily: 'Cairo',
    fontSize: 12,
    fontWeight: FontWeight.w300,
    color: AppColors.textGray,
    height: 1.4,
  );

  static const TextStyle price = TextStyle(
    fontFamily: 'Cairo',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.dangerRed,
  );

  static const TextStyle button = TextStyle(
    fontFamily: 'Cairo',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.backgroundWhite,
  );
}
