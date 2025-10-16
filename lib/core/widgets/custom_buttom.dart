import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool enabled;
  final Color? backgroundColor;
  final Color? shadowColor;
  final Border? border;
  final Color textColor;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    this.width = 328,
    this.height = 44,
    required this.text,
    required this.onPressed,
    this.enabled = true,
    this.backgroundColor,
    this.shadowColor,
    this.border,
    this.textColor = Colors.white,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: height,
        width: width,
        child: ElevatedButton(
          onPressed: enabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor:
            AppColors.primaryBlue
            // side:
            // border?.top ??
            //     BorderSide(color: AppColors.purple600, width: 0.4),
            // shape: RoundedRectangleBorder(
            //   borderRadius: BorderRadius.circular(22),
            // ),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      );
    
  }
}
