import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/routing/router.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_text_styles.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/card_offer.dart';

class OffersPage extends StatefulWidget {
  const OffersPage({super.key});

  @override
  State<OffersPage> createState() => _OffersPageState();
}

class _OffersPageState extends State<OffersPage> {
  List<bool> selectedCards = [false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,

        title: const Text('أختر الباقات اللى تناسبك'),
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, Routes.mainLayout);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          CardOffer(
            title: 'أساسية',
            priceText: '3,000ج.م',
            ribbonText: 'أعلى مشاهدات',
            isChecked: selectedCards[0],
            onChecked: (v) {
              setState(() {
                selectedCards[0] = v ?? false;
              });
            },
            features: [
              FeatureItem(
                svgAsset: 'assets/icons/clock.svg',
                text: 'صلاحية الإعلان 30 يوم',
              ),
            ],
            showBadge: false,
          ),

          CardOffer(
            title: 'أكسترا',
            priceText: '٣,000 ج.م',
            ribbonText: 'أفضل قيمة مقابل سعر',
            isChecked: selectedCards[1],
            onChecked: (v) {
              setState(() {
                selectedCards[1] = v ?? false;
              });
            },
            badgeNumber: 18,
            features: [
              FeatureItem(
                svgAsset: 'assets/svg/globe.svg',
                text: 'صلاحية الإعلان 30 يوم',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/keep.svg',
                text: 'رفع لأعلى القائمة كل 2 يوم',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'تثبيت في مقاول صحي',
              ),
            ],
          ),

          CardOffer(
            title: 'بلس',
            priceText: '3,000ج.م',
            ribbonText: 'الأكثر تميزًا',
            isChecked: selectedCards[2],
            onChecked: (v) {
              setState(() {
                selectedCards[2] = v ?? false;
              });
            },
            features: [
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'صلاحية الإعلان 60 يوم',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'رفع لأعلى القائمة كل يوم',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'تثبيت في مقاول صحي',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'تثبيت في مقاول صحي',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'تثبيت في مقاول صحي',
              ),
              FeatureItem(
                svgAsset: 'assets/svg/rocket.svg',
                text: 'تثبيت في مقاول صحي',
              ),
            ],
            showBadge: true,
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),

            height: 95,
            width: 300,
            decoration: BoxDecoration(
              color: AppColors.textGray.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "باقات مخصصة لك",
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textBlack.withOpacity(0.8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("تواصل معنا لأختيار الباقة المناسبة لك"),
                Text(
                  "فريق المبيعات",
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
