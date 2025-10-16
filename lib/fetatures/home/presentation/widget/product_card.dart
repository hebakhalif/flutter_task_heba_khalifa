import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String currentPrice;
  final String oldPrice;
  final String soldCount;
  final VoidCallback onTap;
  final VoidCallback onCartTap;
  final VoidCallback onFavoriteTap;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.currentPrice,
    required this.oldPrice,
    required this.soldCount,
    required this.onTap,
    required this.onCartTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 190,
        height: 360,
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              child: Image.asset(
                imageUrl,

                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      SvgPicture.asset("assets/svg/bxs_offer.svg"),
                    ],
                  ),
                  const SizedBox(height: 4),

                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/offer.svg',
                        width: 16,
                        height: 16,
                      ),
                      Text(
                        '$currentPrice جم',
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$oldPrice جم',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      SizedBox(width: 5.w),

                      SvgPicture.asset("assets/svg/favorite (1).svg"),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/sold.svg',
                        width: 14,
                        height: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$soldCount تم بيعه',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                    'assets/svg/Company Badge.svg',
                    width: 25.w,
                    height: 25.h,
                  ),
                  SizedBox(width: 25.w),
                  GestureDetector(
                    onTap: onCartTap,
                    child: SvgPicture.asset(
                      'assets/svg/Add To Cart.svg',
                      width: 25.w,
                      height: 25.h,
                    ),
                  ),
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Image.asset(
                      'assets/images/9d49f354-c245-4cac-9644-3d3ef4bf62b8_removalai_preview 1.png',
                      width: 25,
                      height: 25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
