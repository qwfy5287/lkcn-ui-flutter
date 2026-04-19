import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class CardDemo extends StatelessWidget {
  const CardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Card',
      children: [
        DemoSection(
          title: '带标题 + 附加操作',
          child: LkcnCard(
            title: '人气推荐',
            extra: '查看全部',
            onExtraTap: () {},
            child: const Text(
              '这里是卡片内容。瑞幸风格常用「白底圆角卡片 + 浅灰页面底色」的双层结构。',
              style: TextStyle(fontSize: 13, color: LkcnColors.textSecondary),
            ),
          ),
        ),
        DemoSection(
          title: '带 footer',
          child: LkcnCard(
            title: '生椰拿铁',
            footer: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                LkcnButton(
                    text: '取消', type: LkcnButtonType.text, onTap: () {}),
                const SizedBox(width: 8),
                LkcnButton.primary(
                    text: '加购',
                    size: LkcnButtonSize.small,
                    onTap: () {}),
              ],
            ),
            child: const LkcnPrice(value: 9.9, original: 32, prefix: '预估到手'),
          ),
        ),
        DemoSection(
          title: '带阴影 + 可点击',
          child: LkcnCard(
            shadow: true,
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('点击了卡片')),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text('点我试试',
                      style: TextStyle(fontSize: 14)),
                ),
                const Icon(Icons.chevron_right,
                    color: LkcnColors.textTertiary),
              ],
            ),
          ),
        ),
        DemoSection(
          title: '带边框 + 自定义圆角',
          child: LkcnCard(
            border: true,
            radius: LkcnRadius.lg,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: const Text('radius = 16pt，padding = 20pt',
                style: TextStyle(fontSize: 13)),
          ),
        ),
      ],
    );
  }
}
