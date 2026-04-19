import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class TabsDemo extends StatefulWidget {
  const TabsDemo({super.key});
  @override
  State<TabsDemo> createState() => _TabsDemoState();
}

class _TabsDemoState extends State<TabsDemo> {
  int _a = 0;
  int _b = 1;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Tabs',
      children: [
        DemoSection(
          title: '基础',
          desc: '经典 / 天天 9.9 / 我的常点',
          child: SizedBox(
            height: 48,
            child: LkcnTabs(
              tabs: const [
                LkcnTabItem(title: '经典'),
                LkcnTabItem(title: '天天 9.9'),
                LkcnTabItem(title: '我的常点'),
              ],
              active: _a,
              onChange: (i) => setState(() => _a = i),
            ),
          ),
        ),
        DemoSection(
          title: '带徽标',
          child: SizedBox(
            height: 48,
            child: LkcnTabs(
              tabs: const [
                LkcnTabItem(title: '全部'),
                LkcnTabItem(title: '限时', badge: 'HOT'),
                LkcnTabItem(title: '新品', badge: 3),
                LkcnTabItem(title: '已下架'),
              ],
              active: _b,
              onChange: (i) => setState(() => _b = i),
            ),
          ),
        ),
        DemoSection(
          title: '当前选中',
          child: Text('a=$_a · b=$_b',
              style: const TextStyle(
                  fontSize: 12, color: LkcnColors.textSecondary)),
        ),
      ],
    );
  }
}
