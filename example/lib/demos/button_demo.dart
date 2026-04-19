import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class ButtonDemo extends StatelessWidget {
  const ButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Button',
      children: [
        DemoSection(
          title: '类型',
          desc: 'primary / cta / gold / secondary / text / default',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              LkcnButton.primary(text: '立即购买', onTap: () {}),
              LkcnButton.cta(text: '立即领取', onTap: () {}),
              LkcnButton.gold(text: '开通会员', onTap: () {}),
              LkcnButton(
                  text: '次级',
                  type: LkcnButtonType.secondary,
                  onTap: () {}),
              LkcnButton(
                  text: '查看详情',
                  type: LkcnButtonType.text,
                  onTap: () {}),
              LkcnButton(
                  text: '默认',
                  type: LkcnButtonType.defaultType,
                  onTap: () {}),
            ],
          ),
        ),
        DemoSection(
          title: '尺寸',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              LkcnButton.primary(
                  text: '小', size: LkcnButtonSize.small, onTap: () {}),
              LkcnButton.primary(text: '中', onTap: () {}),
              LkcnButton.primary(
                  text: '大', size: LkcnButtonSize.large, onTap: () {}),
            ],
          ),
        ),
        DemoSection(
          title: '形态',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              LkcnButton.primary(text: '胶囊', round: true, onTap: () {}),
              LkcnButton.primary(text: '描边', plain: true, onTap: () {}),
              LkcnButton.cta(text: '胶囊描边', round: true, plain: true, onTap: () {}),
              LkcnButton.primary(text: '禁用', disabled: true, onTap: () {}),
              LkcnButton.primary(text: '加载中', loading: true, onTap: () {}),
            ],
          ),
        ),
        DemoSection(
          title: '块级按钮',
          desc: 'block + round 营销 CTA',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LkcnButton.cta(
                text: '立即开通连续包月 ¥9.9',
                size: LkcnButtonSize.large,
                block: true,
                round: true,
                onTap: () {},
              ),
              const SizedBox(height: 10),
              LkcnButton.primary(
                text: '加入购物车',
                size: LkcnButtonSize.large,
                block: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
