import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class LocationBarDemo extends StatelessWidget {
  const LocationBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'LocationBar',
      children: [
        DemoSection(
          title: '基础',
          child: LkcnLocationBar(
            name: '望京 SOHO T2 店',
            distance: '101m',
            onTap: () {},
          ),
        ),
        DemoSection(
          title: '带右侧操作',
          desc: '菜单页常见：拼单入口',
          child: LkcnLocationBar(
            name: '三里屯太古里店',
            distance: '320m',
            action: const LkcnTag(
              text: '拼单',
              type: LkcnTagType.light,
              color: LkcnTagColor.orange,
              size: LkcnTagSize.small,
            ),
            onActionTap: () {},
          ),
        ),
      ],
    );
  }
}
