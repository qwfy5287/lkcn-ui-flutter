import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class AvatarBadgeDemo extends StatelessWidget {
  const AvatarBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Avatar & Badge',
      children: [
        DemoSection(
          title: 'Avatar · 尺寸与形状',
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              LkcnAvatar(text: '瑞', size: LkcnAvatarSize.small),
              SizedBox(width: 16),
              LkcnAvatar(text: '瑞'),
              SizedBox(width: 16),
              LkcnAvatar(text: '瑞', size: LkcnAvatarSize.large),
              SizedBox(width: 16),
              LkcnAvatar(text: '幸', shape: LkcnAvatarShape.square),
            ],
          ),
        ),
        DemoSection(
          title: 'Avatar · 等级徽标',
          desc: '右下角 Lv3 / Lv5',
          child: Row(
            children: const [
              LkcnAvatar(text: '瑞', level: 'Lv3', size: LkcnAvatarSize.large),
              SizedBox(width: 16),
              LkcnAvatar(text: '幸', level: 'Lv5', size: LkcnAvatarSize.large),
              SizedBox(width: 16),
              LkcnAvatar(text: 'V', level: 'VIP', size: LkcnAvatarSize.large),
            ],
          ),
        ),
        DemoSection(
          title: 'Badge · 数字 / 文字 / 小红点',
          child: Row(
            children: [
              LkcnBadge(
                content: 11,
                child: _iconBox(Icons.local_offer),
              ),
              const SizedBox(width: 24),
              LkcnBadge(
                content: 999,
                max: 99,
                child: _iconBox(Icons.notifications),
              ),
              const SizedBox(width: 24),
              LkcnBadge.dot(child: _iconBox(Icons.mail_outline)),
              const SizedBox(width: 24),
              const LkcnBadge(content: '新品'),
              const SizedBox(width: 8),
              const LkcnBadge(
                  content: 'HOT', color: LkcnColors.accentOrange),
            ],
          ),
        ),
      ],
    );
  }

  Widget _iconBox(IconData icon) => Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: LkcnColors.primaryLight,
          borderRadius: BorderRadius.circular(LkcnRadius.md),
        ),
        child: Icon(icon, color: LkcnColors.primary, size: 24),
      );
}
