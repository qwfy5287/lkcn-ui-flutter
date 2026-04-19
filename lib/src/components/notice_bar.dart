import 'package:flutter/material.dart';
import '../tokens.dart';

enum LkcnNoticeTheme { defaultTheme, blue, orange, gold }

/// LkcnNoticeBar — 对应 lkcn-notice-bar 小程序组件
///
/// 单行问候 / 公告条。用于首页 "Hey, 来跟幸运打个招呼" 的问候栏，
/// 或带 Lv3 徽章的等级信息栏。
class LkcnNoticeBar extends StatelessWidget {
  const LkcnNoticeBar({
    super.key,
    required this.text,
    this.icon,
    this.extra,
    this.theme = LkcnNoticeTheme.blue,
    this.link = false,
    this.onTap,
  });

  final String text;
  final Widget? icon;
  final String? extra;
  final LkcnNoticeTheme theme;
  final bool link;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _palette();
    return InkWell(
      onTap: link ? onTap : null,
      borderRadius: BorderRadius.circular(LkcnRadius.pill),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(LkcnRadius.pill),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              IconTheme(
                data: IconThemeData(color: fg, size: 16),
                child: icon!,
              ),
              const SizedBox(width: 6),
            ],
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 13,
                  color: fg,
                  fontWeight: LkcnTypo.medium,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (extra != null) ...[
              Text(
                extra!,
                style: TextStyle(fontSize: 12, color: fg),
              ),
              if (link) ...[
                const SizedBox(width: 2),
                Icon(Icons.chevron_right, size: 14, color: fg),
              ],
            ] else if (link)
              Icon(Icons.chevron_right, size: 14, color: fg),
          ],
        ),
      ),
    );
  }

  (Color, Color) _palette() => switch (theme) {
        LkcnNoticeTheme.blue => (LkcnColors.primaryLight, LkcnColors.primary),
        LkcnNoticeTheme.orange =>
          (LkcnColors.accentOrangeLight, LkcnColors.accentOrange),
        LkcnNoticeTheme.gold =>
          (LkcnColors.accentGoldLight, LkcnColors.accentGold),
        LkcnNoticeTheme.defaultTheme =>
          (LkcnColors.pageBg, LkcnColors.textPrimary),
      };
}
