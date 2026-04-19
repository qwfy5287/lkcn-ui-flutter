import 'package:flutter/material.dart';
import '../tokens.dart';
import 'badge.dart';

class LkcnTabbarItem {
  const LkcnTabbarItem({
    required this.icon,
    required this.text,
    this.activeIcon,
    this.badge,
    this.dot = false,
  });

  /// 默认图标；可以是 IconData 或 Widget
  final Object icon;

  /// 选中态图标，null 时复用 icon
  final Object? activeIcon;
  final String text;

  /// 徽标数字 / 文字
  final Object? badge;

  /// 小红点
  final bool dot;
}

/// LkcnTabbar — 对应 lkcn-tabbar 小程序组件
///
/// 5 个 Tab 的底部导航，选中态：图标变蓝 + 文字加粗 + 蓝色。
class LkcnTabbar extends StatelessWidget {
  const LkcnTabbar({
    super.key,
    required this.items,
    this.active = 0,
    this.border = true,
    this.onChange,
  });

  final List<LkcnTabbarItem> items;
  final int active;
  final bool border;
  final ValueChanged<int>? onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: border
            ? const Border(
                top: BorderSide(color: LkcnColors.borderLight, width: 0.5))
            : null,
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: List.generate(items.length, (i) {
              final selected = i == active;
              final item = items[i];
              final iconData =
                  (selected ? item.activeIcon ?? item.icon : item.icon);
              final color = selected
                  ? LkcnColors.primary
                  : LkcnColors.textSecondary;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (!selected) onChange?.call(i);
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _wrapBadge(
                        _renderIcon(iconData, color, selected),
                        item,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.text,
                        style: TextStyle(
                          fontSize: 10,
                          color: color,
                          fontWeight: selected ? LkcnTypo.bold : LkcnTypo.medium,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _renderIcon(Object data, Color color, bool selected) {
    if (data is IconData) {
      return Icon(data, size: 22, color: color);
    }
    if (data is Widget) return data;
    return const SizedBox(width: 22, height: 22);
  }

  Widget _wrapBadge(Widget icon, LkcnTabbarItem item) {
    if (item.dot) return LkcnBadge.dot(child: icon);
    if (item.badge != null) return LkcnBadge(content: item.badge, child: icon);
    return icon;
  }
}
