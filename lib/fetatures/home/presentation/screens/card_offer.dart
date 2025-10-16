import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_spacing.dart';

class FeatureItem {
  final String svgAsset;
  final String text;
  FeatureItem({required this.svgAsset, required this.text});
}

class CardOffer extends StatelessWidget {
  final String title;
  final String priceText;
  final String ribbonText;
  final bool isChecked;
  final ValueChanged<bool?>? onChecked;
  final List<FeatureItem> features;
  final int badgeNumber;
  final VoidCallback? onTap;
  final bool showBadge;

  const CardOffer({
    super.key,
    required this.title,
    required this.priceText,
    required this.ribbonText,
    this.isChecked = false,
    this.onChecked,
    required this.features,
    this.badgeNumber = 0,
    this.onTap,
    this.showBadge = true,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: AppPadding.h10v8,
            padding: AppPadding.fromLTRB,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.textGray.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: isChecked,
                      onChanged: onChecked,
                      activeColor: const Color(0xFF0069D9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      priceText,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFEB6A23),
                      ),
                    ),

                    SizedBox(width: 8.w),

                    if (showBadge)
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Color(0xFFE9F0EA)),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(
                                '$badgeNumber',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF228B22),
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'ضعف عدد\nالمشاهدات',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 10, height: 1.1),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 10),

                Column(
                  children:
                      features
                          .map(
                            (f) => Padding(
                              padding: AppPadding.vertical5,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: SvgPicture.asset(
                                      f.svgAsset,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      f.text,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                ),
              ],
            ),
          ),

          Positioned(
            top: -10,
            right: 14,
            child: Container(
              padding: AppPadding.v5h10,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE4E1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                ribbonText,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFCC3A3A),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
