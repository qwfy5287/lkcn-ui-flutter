import 'package:flutter/material.dart';
import '../tokens.dart';

class LkcnCoupon {
  const LkcnCoupon({
    required this.value,
    this.label = '商品兑换券',
    this.actionText = '使用',
  });
  final Object value;
  final String label;
  final String actionText;
}

/// LkcnCouponScroll — 对应 lkcn-coupon-scroll 小程序组件
///
/// 菜单页顶部横滑票据券栏。红色票根 + 白色主体 + 左边半圆缺口，
/// 模拟瑞幸 ¥9.9 兑换券的视觉。
class LkcnCouponScroll extends StatelessWidget {
  const LkcnCouponScroll({
    super.key,
    required this.coupons,
    this.onTap,
  });

  final List<LkcnCoupon> coupons;

  /// detail: (index, coupon)
  final void Function(int index, LkcnCoupon coupon)? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: LkcnSpacing.pagePadding),
        itemCount: coupons.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final c = coupons[i];
          return GestureDetector(
            onTap: () => onTap?.call(i, c),
            child: CustomPaint(
              painter: _CouponPainter(),
              child: Container(
                width: 220,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              '¥',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: LkcnTypo.bold,
                                height: 1,
                              ),
                            ),
                            Text(
                              '${c.value}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          c.label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(LkcnRadius.pill),
                      ),
                      child: Text(
                        c.actionText,
                        style: const TextStyle(
                          color: LkcnColors.accentRed,
                          fontSize: 12,
                          fontWeight: LkcnTypo.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CouponPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = LkcnColors.accentRed;
    final r = 12.0;
    final path = Path()
      ..moveTo(r, 0)
      ..lineTo(size.width - r, 0)
      ..quadraticBezierTo(size.width, 0, size.width, r)
      ..lineTo(size.width, size.height - r)
      ..quadraticBezierTo(size.width, size.height, size.width - r, size.height)
      ..lineTo(r, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - r)
      // 左侧中部留缺口
      ..lineTo(0, size.height * 0.5 + 6)
      ..arcToPoint(
        Offset(0, size.height * 0.5 - 6),
        radius: const Radius.circular(6),
        clockwise: false,
      )
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
