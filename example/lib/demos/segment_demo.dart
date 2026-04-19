import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class SegmentDemo extends StatefulWidget {
  const SegmentDemo({super.key});
  @override
  State<SegmentDemo> createState() => _SegmentDemoState();
}

class _SegmentDemoState extends State<SegmentDemo> {
  int _a = 0;
  int _b = 1;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Segment',
      children: [
        DemoSection(
          title: '胶囊（默认）',
          desc: '自提 / 外送 · 菜单页顶部',
          child: Row(
            children: [
              LkcnSegment(
                items: const ['自提', '外送'],
                active: _a,
                onChange: (i) => setState(() => _a = i),
              ),
            ],
          ),
        ),
        DemoSection(
          title: '三项 · 圆角方形',
          child: Row(
            children: [
              LkcnSegment(
                items: const ['到店', '外卖', '自取'],
                active: _b,
                round: false,
                onChange: (i) => setState(() => _b = i),
              ),
            ],
          ),
        ),
        DemoSection(
          title: '当前选中',
          child: Text('index = $_a / $_b',
              style: const TextStyle(
                  fontSize: 12, color: LkcnColors.textSecondary)),
        ),
      ],
    );
  }
}
