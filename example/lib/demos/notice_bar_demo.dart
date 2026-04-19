import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class NoticeBarDemo extends StatelessWidget {
  const NoticeBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'NoticeBar',
      children: [
        DemoSection(
          title: 'blue（默认）',
          child: const LkcnNoticeBar(
            text: 'Hey, 来跟幸运打个招呼',
            link: true,
          ),
        ),
        DemoSection(
          title: 'orange · 营销',
          child: const LkcnNoticeBar(
            text: '¥9.9 元到手美式等你解锁',
            icon: Icon(Icons.campaign),
            theme: LkcnNoticeTheme.orange,
            link: true,
          ),
        ),
        DemoSection(
          title: 'gold · 等级 / 会员',
          child: const LkcnNoticeBar(
            text: '已升级至小金鹿，解锁 3 张兑换券',
            icon: Icon(Icons.workspace_premium),
            extra: 'Lv3',
            theme: LkcnNoticeTheme.gold,
            link: true,
          ),
        ),
        DemoSection(
          title: 'default · 极简',
          child: const LkcnNoticeBar(
            text: '系统维护公告：今晚 00:00-01:00',
            theme: LkcnNoticeTheme.defaultTheme,
          ),
        ),
      ],
    );
  }
}
