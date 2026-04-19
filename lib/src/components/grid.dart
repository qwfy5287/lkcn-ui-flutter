import 'package:flutter/material.dart';
import '../tokens.dart';
import 'badge.dart';

class LkcnGridItem {
  const LkcnGridItem({
    required this.icon,
    required this.text,
    this.desc,
    this.badge,
    this.dot = false,
  });

  /// IconData / Widget / 图片 URL
  final Object icon;
  final String text;
  final String? desc;
  final Object? badge;
  final bool dot;
}

/// LkcnGrid — 对应 lkcn-grid 小程序组件
///
/// 宫格导航，用于「我的」资产入口（订单 / 卡券 / 优惠券 / 招商 / 租赁），
/// 以及首页二级入口（卡券 / 礼品卡 / 福利 / 拼单）。
class LkcnGrid extends StatelessWidget {
  const LkcnGrid({
    super.key,
    required this.items,
    this.column = 4,
    this.border = false,
    this.onItemTap,
  });

  final List<LkcnGridItem> items;
  final int column;
  final bool border;
  final ValueChanged<int>? onItemTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellW = constraints.maxWidth / column;
        return Wrap(
          children: List.generate(items.length, (i) {
            return SizedBox(
              width: cellW,
              child: _Cell(
                item: items[i],
                border: border,
                onTap: () => onItemTap?.call(i),
              ),
            );
          }),
        );
      },
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.item, required this.border, required this.onTap});
  final LkcnGridItem item;
  final bool border;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: border
            ? const BoxDecoration(
                border: Border(
                  right: BorderSide(color: LkcnColors.borderLight, width: 0.5),
                  bottom: BorderSide(color: LkcnColors.borderLight, width: 0.5),
                ),
              )
            : null,
        child: Column(
          children: [
            _buildIcon(),
            const SizedBox(height: 6),
            Text(
              item.text,
              style: const TextStyle(
                fontSize: 12,
                color: LkcnColors.textPrimary,
                fontWeight: LkcnTypo.medium,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (item.desc != null) ...[
              const SizedBox(height: 2),
              Text(
                item.desc!,
                style: const TextStyle(
                  fontSize: 10,
                  color: LkcnColors.textTertiary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    Widget icon;
    if (item.icon is IconData) {
      icon = Icon(item.icon as IconData, size: 28, color: LkcnColors.primary);
    } else if (item.icon is Widget) {
      icon = item.icon as Widget;
    } else if (item.icon is String) {
      final s = item.icon as String;
      icon = s.startsWith('http')
          ? Image.network(s, width: 36, height: 36)
          : Image.asset(s, width: 36, height: 36);
    } else {
      icon = const SizedBox(width: 36, height: 36);
    }
    final sized = SizedBox(width: 36, height: 36, child: Center(child: icon));
    if (item.dot) return LkcnBadge.dot(child: sized);
    if (item.badge != null) return LkcnBadge(content: item.badge, child: sized);
    return sized;
  }
}
