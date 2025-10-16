import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';

class ViewRow extends StatelessWidget {
  const ViewRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4EC), 
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check, color: Colors.green.shade600, size: 18),
          const SizedBox(width: 5),
          Text(
            'شحن مجاني',
            style: TextStyle(
              color: Colors.green.shade600,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
          Spacer(),
          const SizedBox(width: 5),
          Text(
            '  لأي عرض تطلبه دلوقتي!',
            style: TextStyle(
              color: AppColors.textBlack,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
