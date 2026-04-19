import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class TagDemo extends StatelessWidget {
  const TagDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Tag',
      children: [
        DemoSection(
          title: '类型',
          desc: 'filled / outlined / light / plain',
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: const [
              LkcnTag(text: 'filled', type: LkcnTagType.filled),
              LkcnTag(text: 'outlined'),
              LkcnTag(text: 'light', type: LkcnTagType.light),
              LkcnTag(text: 'plain', type: LkcnTagType.plain),
            ],
          ),
        ),
        DemoSection(
          title: '颜色',
          desc: 'blue / orange / green / gold / red',
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: const [
              LkcnTag(text: 'blue', type: LkcnTagType.light),
              LkcnTag(
                  text: 'orange',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.orange),
              LkcnTag(
                  text: 'green',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.green),
              LkcnTag(
                  text: 'gold',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.gold),
              LkcnTag(
                  text: 'red',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.red),
            ],
          ),
        ),
        DemoSection(
          title: '商品背书（light 风格）',
          desc: '瑞幸菜单卡常见组合',
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: const [
              LkcnTag(
                  text: '全球销量第一',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.gold),
              LkcnTag(
                  text: 'IIAC 金奖',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.orange),
              LkcnTag(
                  text: '0 脂百大卡',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.green),
              LkcnTag(
                  text: '100% 清爽椰子水',
                  type: LkcnTagType.light,
                  color: LkcnTagColor.blue),
            ],
          ),
        ),
        DemoSection(
          title: '胶囊 + 尺寸',
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: const [
              LkcnTag(
                  text: 'small',
                  type: LkcnTagType.filled,
                  color: LkcnTagColor.blue,
                  size: LkcnTagSize.small,
                  round: true),
              LkcnTag(
                  text: 'medium',
                  type: LkcnTagType.filled,
                  color: LkcnTagColor.blue,
                  round: true),
              LkcnTag(
                  text: 'large',
                  type: LkcnTagType.filled,
                  color: LkcnTagColor.blue,
                  size: LkcnTagSize.large,
                  round: true),
            ],
          ),
        ),
      ],
    );
  }
}
