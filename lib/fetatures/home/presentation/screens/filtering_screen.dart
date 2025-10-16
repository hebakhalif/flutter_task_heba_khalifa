import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_colors.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_spacing.dart';
import 'package:flutter_task_heba_khalifa/core/widgets/custom_buttom.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/build_divider.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/filter_section_widget.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/range_widget.dart';

class FilteringScreen extends StatelessWidget {
  const FilteringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,

        title: const Text('فلترة'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.close),
        ),
      ),

      body: Padding(
        padding: AppPadding.h15v15,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("الفئة"),

              Row(
                children: [
                  SvgPicture.asset(
                    "assets/svg/material-symbols_real-estate-agent-rounded.svg",
                  ),
                  SizedBox(width: 20),
                  Text('عقارات\nفلل البيع'),
                  Spacer(),
                  Text("تغيير", style: TextStyle(color: AppColors.primaryBlue)),
                ],
              ),
              buildDivider(),

              Row(
                children: [
                  SvgPicture.asset("assets/svg/location_on (2).svg"),
                  SizedBox(width: 20),
                  Text('الموقع\n مصر'),
                  Spacer(),
                  SvgPicture.asset("assets/svg/chevron_backward.svg"),
                ],
              ),
              buildDivider(),

              Text("الأقساط الشهرية"),
              SizedBox(height: 10.h),

              PriceRangeWidget(),
              SizedBox(height: 10.h),

              FilterSectionWidget(
                title: 'النوع',
                options: ['الكل', 'توين هاوس', 'تاون هاوس', 'فيلا منفصلة'],
                initialSelected: 'الكل',
              ),
              SizedBox(height: 16.h),
              FilterSectionWidget(
                title: 'عدد الغرف',
                options: ['الكل', 'غرفتين', '3 غرف', '4 غرف', '5 غرف+'],
                initialSelected: '5 غرف+',
              ),
              SizedBox(height: 16.h),
              Text(
                'السعر',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textDirection: TextDirection.rtl,
              ),
              SizedBox(height: 8.h),
              PriceRangeWidget(minHint: 'أقل سعر', maxHint: 'أقصى سعر'),
              SizedBox(height: 16.h),
              FilterSectionWidget(
                title: 'طريقة الدفع',
                options: ['أى', 'تقسيط', 'كاش'],
                initialSelected: 'كاش',
              ),
              SizedBox(height: 16.h),
              FilterSectionWidget(
                title: 'حالة العقار',
                options: ['أى', 'قيد الإنشاء', 'جاهز'],
                initialSelected: 'جاهز',
              ),
              SizedBox(height: 16.h),

              CustomButton(text: "شاهد 10,000+ نتائج", onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
