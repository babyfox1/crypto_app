import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/crypto_model.dart';

class CryptoListItem extends StatelessWidget {
  final CryptoModel crypto;
  final int index;

  const CryptoListItem({
    super.key,
    required this.crypto,
    required this.index,
  });

  Color generateRgbColor(int index) {
    final int colorValue = (index * 2654435761) % 0x1000000;
    return Color(0xFF000000 + colorValue);
  }

  String formatPrice(double price) {
    return '\$${price.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = generateRgbColor(index);

    return SizedBox(
      width: 375.w,
      height: 84.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            SizedBox(width: 17.w),
            Expanded(
              child: Text(
                crypto.symbol.isNotEmpty ? crypto.symbol : 'N/A',
                style: TextStyle(
                  fontSize: 17.sp,
                  color: const Color(0xFF17171A),
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SF Pro Text',
                ),
              ),
            ),
            Text(
              formatPrice(crypto.priceUsd),
              style: TextStyle(
                fontSize: 17.sp,
                color: const Color(0xFF17171A),
                fontWeight: FontWeight.w600,
                fontFamily: 'SF Pro Text',
              ),
            ),
          ],
        ),
      ),
    );
  }
}