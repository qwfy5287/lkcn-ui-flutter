import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class PromoCardDemo extends StatelessWidget {
  const PromoCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'PromoCard',
      children: [
        DemoSection(
          title: 'horizontal · 图文横排',
          child: LkcnPromoCard(
            title: '开卡立享',
            subtitle: '连续包月 ¥9.9 起',
            bgColor: LkcnColors.accentRedLight,
            titleColor: LkcnColors.accentRed,
            actionText: '立即开通',
            actionColor: LkcnColors.accentRed,
            imageWidget: Container(
              decoration: BoxDecoration(
                color: LkcnColors.accentRed,
                borderRadius: BorderRadius.circular(LkcnRadius.sm),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.workspace_premium,
                  color: Colors.white, size: 36),
            ),
            onTap: () {},
          ),
        ),
        DemoSection(
          title: 'vertical · 二列',
          child: Row(
            children: [
              Expanded(
                child: LkcnPromoCard(
                  title: '自嘲熊周边',
                  subtitle: '联名首发',
                  layout: LkcnPromoLayout.vertical,
                  bgColor: LkcnColors.accentGoldLight,
                  imageWidget: Container(
                    color: LkcnColors.accentGold,
                    height: 80,
                    alignment: Alignment.center,
                    child: const Icon(Icons.cake,
                        color: Colors.white, size: 32),
                  ),
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: LkcnPromoCard(
                  title: '卡皮巴拉玻璃杯',
                  subtitle: '收藏即送',
                  layout: LkcnPromoLayout.vertical,
                  bgColor: LkcnColors.accentGreenLight,
                  imageWidget: Container(
                    color: LkcnColors.accentGreen,
                    height: 80,
                    alignment: Alignment.center,
                    child: const Icon(Icons.local_drink,
                        color: Colors.white, size: 32),
                  ),
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
        DemoSection(
          title: 'banner · 大 banner',
          child: LkcnPromoCard(
            title: '埃塞金烘系列',
            subtitle: '上新 · 爆款预定',
            layout: LkcnPromoLayout.banner,
            height: 140,
            titleColor: Colors.white,
            subtitleColor: Colors.white70,
            imageWidget: Container(color: const Color(0xFF2A1810)),
            actionText: '立即购买',
            actionColor: LkcnColors.accentOrange,
            onTap: () {},
          ),
        ),
      ],
    );
  }
}
