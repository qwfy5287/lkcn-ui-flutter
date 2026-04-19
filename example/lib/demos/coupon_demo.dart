import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class CouponDemo extends StatelessWidget {
  const CouponDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'CouponScroll',
      children: [
        DemoSection(
          title: '菜单页顶部横滑券栏',
          desc: '红色票据风格 + 左侧缺口',
          child: SizedBox(
            height: 56,
            child: LkcnCouponScroll(
              coupons: const [
                LkcnCoupon(value: 9.9, label: '商品兑换券'),
                LkcnCoupon(value: 15, label: '满 25 减 15'),
                LkcnCoupon(value: 5, label: '满 20 减 5', actionText: '去使用'),
                LkcnCoupon(value: 20, label: '会员专享', actionText: '领取'),
              ],
              onTap: (i, c) {},
            ),
          ),
        ),
      ],
    );
  }
}
