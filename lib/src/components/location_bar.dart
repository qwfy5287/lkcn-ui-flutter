import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnLocationBar — 对应 lkcn-location-bar 小程序组件
///
/// 菜单页顶部门店定位条。主文案 + 距离副文案 + 右侧「切换门店 ▼」。
class LkcnLocationBar extends StatelessWidget {
  const LkcnLocationBar({
    super.key,
    required this.name,
    this.distance,
    this.action,
    this.onTap,
    this.onActionTap,
  });

  final String name;
  final String? distance;

  /// 右侧自定义操作区，null 时不显示
  final Widget? action;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: LkcnSpacing.pagePadding, vertical: 12),
        child: Row(
          children: [
            const Icon(Icons.location_on, size: 18, color: LkcnColors.primary),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: LkcnTypo.bold,
                  color: LkcnColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.keyboard_arrow_down,
                size: 18, color: LkcnColors.textSecondary),
            if (distance != null) ...[
              const SizedBox(width: 8),
              Text(
                distance!,
                style: const TextStyle(
                  fontSize: 12,
                  color: LkcnColors.textSecondary,
                ),
              ),
            ],
            const Spacer(),
            if (action != null)
              GestureDetector(onTap: onActionTap, child: action!),
          ],
        ),
      ),
    );
  }
}
