import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class PriceDemo extends StatelessWidget {
  const PriceDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Price',
      children: [
        DemoSection(
          title: '三段式价格',
          desc: '到手价 + 前缀 + 原价划线',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              LkcnPrice(value: 9.9, original: 32, prefix: '预估到手'),
              SizedBox(height: 12),
              LkcnPrice(value: 8.9, prefix: '一口价'),
              SizedBox(height: 12),
              LkcnPrice(value: 19.9, original: 39.9, prefix: '会员价'),
            ],
          ),
        ),
        DemoSection(
          title: '大号',
          desc: '价格浮层 / 详情页',
          child: const LkcnPrice(
            value: 29.9,
            original: 49.9,
            size: LkcnPriceSize.large,
          ),
        ),
        DemoSection(
          title: '自定义色',
          desc: '会员价用品牌蓝',
          child: const LkcnPrice(
            value: 19.9,
            prefix: '会员专享',
            color: LkcnColors.primary,
          ),
        ),
        DemoSection(
          title: '带后缀（信息图标）',
          child: const LkcnPrice(
            value: 9.9,
            original: 32,
            prefix: '预估到手',
            suffix: Icon(Icons.info_outline,
                size: 13, color: LkcnColors.textTertiary),
          ),
        ),
      ],
    );
  }
}
