import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class MembershipPlanDemo extends StatefulWidget {
  const MembershipPlanDemo({super.key});
  @override
  State<MembershipPlanDemo> createState() => _MembershipPlanDemoState();
}

class _MembershipPlanDemoState extends State<MembershipPlanDemo> {
  int _plan = 0;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'MembershipPlan',
      children: [
        DemoSection(
          title: '方案选择器 + 订阅 CTA',
          desc: '连续包月 vs 月卡',
          child: LkcnMembershipPlan(
            plans: const [
              LkcnPlan(
                name: '连续包月',
                price: 9.9,
                originalPrice: 19.9,
                desc: '到期以 ¥9.9 自动续费，可随时取消',
                badge: '爆款天天 9.9 起',
              ),
              LkcnPlan(
                name: '月卡',
                price: 19.9,
                desc: '一次性开通 30 天',
              ),
            ],
            active: _plan,
            agreement: '开通会员代表接受',
            agreementLinks: const [
              LkcnAgreementLink(text: '《会员服务协议》'),
              LkcnAgreementLink(text: '《自动续费协议》'),
            ],
            onChange: (i) => setState(() => _plan = i),
            onSubscribe: (p, agreed) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(
                    content: Text(
                        '订阅 ${p.name} · 已勾选协议: $agreed'))),
          ),
        ),
      ],
    );
  }
}
