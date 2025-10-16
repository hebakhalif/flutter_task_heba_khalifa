import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/home_screen.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/offer_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> navItems = [
    {"icon": "assets/svg/bungalow.svg", "label": "الرئيسية"},
    {"icon": "assets/svg/chat.svg", "label": "محادثة"},
    {"icon": "assets/svg/add_box.svg", "label": "أضف إعلان"},
    {"icon": "assets/svg/dataset (1).svg", "label": "إعلاناتى"},
    {"icon": "assets/svg/account_circle.svg", "label": "حسابى"},
  ];

  final List<Widget> pages = [
  HomeScreen(),
  const Center(child: Text("صفحة المحادثة")),
  const Center(child: Text("صفحة إضافة إعلان")),
  const Center(child: Text("صفحة إعلاناتي")),
  OffersPage(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
       body: pages[_selectedIndex],

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(navItems.length, (index) {
            final item = navItems[index];
            final bool isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    item["icon"],
                    width: 25,
                    height: 25,
                    colorFilter: ColorFilter.mode(
                      isSelected
                          ? (index == 2 ? Colors.blue : Colors.black)
                          : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    item["label"],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color:
                          isSelected
                              ? (index == 2 ? Colors.blue : Colors.black)
                              : Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 6),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: isSelected ? 30 : 0,
                    height: 2,
                    decoration: BoxDecoration(
                      color:
                          isSelected
                              ? (index == 2 ? Colors.blue : Colors.black)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
