import 'package:flutter/material.dart';
import '../tokens.dart';
import 'button.dart';

class LkcnPlan {
  const LkcnPlan({
    required this.name,
    required this.price,
    this.originalPrice,
    this.desc,
    this.badge,
    this.ctaText,
  });

  final String name;
  final Object price;
  final Object? originalPrice;

  /// 方案说明，如「到期以 ¥9.9 自动续费 可随时取消」
  final String? desc;

  /// 角标，如「爆款天天 9.9 起」
  final String? badge;

  /// 自定义 CTA 文案，null 时使用 [LkcnMembershipPlan.ctaText]
  final String? ctaText;
}

class LkcnAgreementLink {
  const LkcnAgreementLink({required this.text, this.url});
  final String text;
  final String? url;
}

/// LkcnMembershipPlan — 对应 lkcn-membership-plan 小程序组件
///
/// 会员卡页底部：方案 tab 切换 + 价格展示 + 订阅 CTA + 协议链接。
class LkcnMembershipPlan extends StatefulWidget {
  const LkcnMembershipPlan({
    super.key,
    required this.plans,
    this.active = 0,
    this.ctaText = '立即开通',
    this.agreement,
    this.agreementLinks = const [],
    this.onChange,
    this.onSubscribe,
    this.onLinkTap,
  });

  final List<LkcnPlan> plans;
  final int active;
  final String ctaText;
  final String? agreement;
  final List<LkcnAgreementLink> agreementLinks;
  final ValueChanged<int>? onChange;

  /// 订阅回调，bool=是否已勾选协议
  final void Function(LkcnPlan plan, bool agreed)? onSubscribe;
  final void Function(int index, LkcnAgreementLink link)? onLinkTap;

  @override
  State<LkcnMembershipPlan> createState() => _LkcnMembershipPlanState();
}

class _LkcnMembershipPlanState extends State<LkcnMembershipPlan> {
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    final plan = widget.plans[widget.active];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(LkcnRadius.lg),
          topRight: Radius.circular(LkcnRadius.lg),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: List.generate(widget.plans.length, (i) {
              final selected = i == widget.active;
              final p = widget.plans[i];
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (!selected) widget.onChange?.call(i);
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                        right: i < widget.plans.length - 1 ? 8 : 0),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color:
                          selected ? LkcnColors.accentRedLight : LkcnColors.pageBg,
                      borderRadius: BorderRadius.circular(LkcnRadius.md),
                      border: Border.all(
                        color: selected
                            ? LkcnColors.accentRed
                            : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.name,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: LkcnTypo.bold,
                                color: selected
                                    ? LkcnColors.accentRed
                                    : LkcnColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '¥',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: LkcnTypo.bold,
                                    color: selected
                                        ? LkcnColors.accentRed
                                        : LkcnColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  '${p.price}',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    height: 1,
                                    color: selected
                                        ? LkcnColors.accentRed
                                        : LkcnColors.textPrimary,
                                  ),
                                ),
                                if (p.originalPrice != null) ...[
                                  const SizedBox(width: 4),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 3),
                                    child: Text(
                                      '¥${p.originalPrice}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: LkcnColors.textTertiary,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                        if (p.badge != null)
                          Positioned(
                            right: -4,
                            top: -8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: const BoxDecoration(
                                color: LkcnColors.accentRed,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(LkcnRadius.sm),
                                  topRight: Radius.circular(LkcnRadius.sm),
                                  bottomLeft: Radius.circular(LkcnRadius.sm),
                                ),
                              ),
                              child: Text(
                                p.badge!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: LkcnTypo.bold,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          if (plan.desc != null) ...[
            const SizedBox(height: 10),
            Text(
              plan.desc!,
              style: const TextStyle(
                fontSize: 11,
                color: LkcnColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 12),
          LkcnButton.cta(
            text: plan.ctaText ?? widget.ctaText,
            size: LkcnButtonSize.large,
            block: true,
            round: true,
            onTap: () => widget.onSubscribe?.call(plan, _agreed),
          ),
          if (widget.agreement != null || widget.agreementLinks.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => setState(() => _agreed = !_agreed),
                  child: Container(
                    width: 14,
                    height: 14,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: BoxDecoration(
                      color:
                          _agreed ? LkcnColors.accentRed : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            _agreed ? LkcnColors.accentRed : LkcnColors.borderDark,
                      ),
                    ),
                    child: _agreed
                        ? const Icon(Icons.check,
                            color: Colors.white, size: 10)
                        : null,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Wrap(
                    children: [
                      if (widget.agreement != null)
                        Text(
                          widget.agreement!,
                          style: const TextStyle(
                            fontSize: 10,
                            color: LkcnColors.textTertiary,
                          ),
                        ),
                      for (var i = 0; i < widget.agreementLinks.length; i++)
                        GestureDetector(
                          onTap: () => widget.onLinkTap
                              ?.call(i, widget.agreementLinks[i]),
                          child: Text(
                            widget.agreementLinks[i].text,
                            style: const TextStyle(
                              fontSize: 10,
                              color: LkcnColors.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
