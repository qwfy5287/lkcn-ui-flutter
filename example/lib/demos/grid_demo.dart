import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class GridDemo extends StatelessWidget {
  const GridDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Grid',
      children: [
        DemoSection(
          title: '5 列 · 我的资产入口',
          child: LkcnGrid(
            column: 5,
            items: const [
              LkcnGridItem(icon: Icons.receipt_long, text: '订单'),
              LkcnGridItem(
                  icon: Icons.local_cafe, text: '咖啡卡券', badge: 11),
              LkcnGridItem(
                  icon: Icons.card_giftcard, text: '优惠券', dot: true),
              LkcnGridItem(icon: Icons.store_mall_directory, text: '招商'),
              LkcnGridItem(icon: Icons.home_work, text: '租赁'),
            ],
            onItemTap: (i) {},
          ),
        ),
        DemoSection(
          title: '4 列 · 首页二级入口',
          child: LkcnGrid(
            column: 4,
            items: const [
              LkcnGridItem(icon: Icons.card_giftcard, text: '咖啡卡券'),
              LkcnGridItem(icon: Icons.redeem, text: '礼品卡'),
              LkcnGridItem(
                  icon: Icons.local_offer, text: '福利中心', dot: true),
              LkcnGridItem(icon: Icons.group, text: '拼单满减'),
            ],
          ),
        ),
        DemoSection(
          title: '3 列 · 带描述',
          child: LkcnGrid(
            column: 3,
            items: const [
              LkcnGridItem(
                  icon: Icons.coffee, text: '到店取', desc: '自提更快'),
              LkcnGridItem(
                  icon: Icons.delivery_dining,
                  text: '幸运送',
                  desc: '最快 30 分钟'),
              LkcnGridItem(
                  icon: Icons.local_mall, text: '瑞幸即享', desc: '囤货更省'),
            ],
          ),
        ),
      ],
    );
  }
}
