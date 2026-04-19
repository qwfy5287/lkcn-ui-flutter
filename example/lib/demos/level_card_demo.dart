import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class LevelCardDemo extends StatelessWidget {
  const LevelCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'LevelCard',
      children: [
        DemoSection(
          title: 'gold · 小金鹿',
          desc: '瑞幸"我的"页默认等级皮肤',
          child: const LkcnLevelCard(
            level: 3,
            levelName: '小金鹿',
            points: 1348,
            pointsLabel: '小蓝豆',
            expiry: '2026-05-25 到期',
            progressPercent: 72,
            hint: '还差 53 个小蓝豆可升级，去冲刺',
          ),
        ),
        DemoSection(
          title: 'blue',
          child: const LkcnLevelCard(
            level: 1,
            levelName: '小蓝鹿',
            points: 128,
            pointsLabel: '积分',
            theme: LkcnLevelTheme.blue,
            progressPercent: 32,
            hint: '再消费 3 杯升级',
          ),
        ),
        DemoSection(
          title: 'brown',
          child: const LkcnLevelCard(
            level: 5,
            levelName: '至尊鹿',
            points: 9999,
            pointsLabel: '积分',
            theme: LkcnLevelTheme.brown,
            showProgress: false,
            hint: '已达顶级',
          ),
        ),
      ],
    );
  }
}
