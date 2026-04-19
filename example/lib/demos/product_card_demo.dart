import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class ProductCardDemo extends StatefulWidget {
  const ProductCardDemo({super.key});
  @override
  State<ProductCardDemo> createState() => _ProductCardDemoState();
}

class _ProductCardDemoState extends State<ProductCardDemo> {
  int _q1 = 0;
  int _q2 = 2;
  int _q3 = 0;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'ProductCard',
      children: [
        DemoSection(
          title: '完整形态',
          desc: '图 + 角标 + 标题 + 标签组 + 描述 + 三段式价格 + 加购',
          child: LkcnProductCard(
            imageWidget: _Cup(
                bg: const [Color(0xFFFBF3E6), Color(0xFFEED9B5)],
                liquid: const [Color(0xFFE3A570), Color(0xFF7B3A10)]),
            title: '生椰拿铁',
            tags: const ['全球销量第一', '瑞幸专属生椰岛', 'IIAC 金奖'],
            desc: '100% 椰肉压榨，顺滑回甘',
            price: 9.9,
            originalPrice: 32,
            pricePrefix: '预估到手',
            badge: '新品',
            quantity: _q1,
            onQuantityChanged: (v) => setState(() => _q1 = v),
          ),
        ),
        DemoSection(
          title: '蓝色角标 · 已加购',
          child: LkcnProductCard(
            imageWidget: _Cup(
                bg: const [Color(0xFFE8EEF5), Color(0xFFC5D3E2)],
                liquid: const [Color(0xFF3A2010), Color(0xFF1A0A05)]),
            title: '椰云冰美式',
            tags: const ['0 脂百大卡'],
            desc: '冰爽醒神，无负担',
            price: 8.9,
            pricePrefix: '一口价',
            badge: '回归',
            badgeColor: LkcnProductBadgeColor.blue,
            quantity: _q2,
            onQuantityChanged: (v) => setState(() => _q2 = v),
          ),
        ),
        DemoSection(
          title: '最简形态',
          desc: '无标签 / 无描述 / 无角标',
          child: LkcnProductCard(
            imageWidget: _Cup(
                bg: const [Color(0xFFFCF4E4), Color(0xFFE8C994)],
                liquid: const [Color(0xFFCFA26C), Color(0xFF6E3E1D)]),
            title: '三重生椰拿铁',
            price: 14.9,
            quantity: _q3,
            onQuantityChanged: (v) => setState(() => _q3 = v),
          ),
        ),
      ],
    );
  }
}

class _Cup extends StatelessWidget {
  const _Cup({required this.bg, required this.liquid});
  final List<Color> bg;
  final List<Color> liquid;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: bg,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Container(
          width: 48,
          height: 64,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: liquid,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(8),
            ),
          ),
        ),
      ),
    );
  }
}
