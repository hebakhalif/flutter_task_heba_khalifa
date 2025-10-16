import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';

class CategoriesTap extends StatefulWidget {
  const CategoriesTap({super.key});

  @override
  State<CategoriesTap> createState() => _CategoriesTapState();
}

class _CategoriesTapState extends State<CategoriesTap> {
  int selectedIndex = 0;

  final List<String> tabs = ['كل العروض', 'ملابس', 'إكسسوارات', 'الكترونيات'];

  @override
  Widget build(BuildContext context) {
    final Color activeColor = AppColors.accentOrange;
    final Color inactiveColor = AppColors.neutralGray;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 41,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: tabs.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final bool isSelected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color:
                        isSelected
                            ? activeColor.withOpacity(0.1)
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: isSelected ? activeColor : inactiveColor,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        color: isSelected ? activeColor : inactiveColor,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
