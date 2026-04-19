import 'package:flutter/material.dart';
import '../tokens.dart';

class LkcnTabItem {
  const LkcnTabItem({required this.title, this.badge});
  final String title;
  final Object? badge;
}

/// LkcnTabs — 对应 lkcn-tabs 小程序组件
///
/// 经典下划线式分段切换，选中态加粗 + 蓝色下划线。用于「经典 / 天天
/// 9.9 / 我的常点」这种水平分组。
class LkcnTabs extends StatelessWidget {
  const LkcnTabs({
    super.key,
    required this.tabs,
    this.active = 0,
    this.onChange,
  });

  final List<LkcnTabItem> tabs;
  final int active;
  final ValueChanged<int>? onChange;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: LkcnSpacing.pagePadding),
        itemCount: tabs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (_, i) {
          final selected = i == active;
          final tab = tabs[i];
          return GestureDetector(
            onTap: () {
              if (!selected) onChange?.call(i);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      tab.title,
                      style: TextStyle(
                        fontSize: selected ? 16 : 14,
                        fontWeight: selected ? LkcnTypo.bold : LkcnTypo.medium,
                        color: selected
                            ? LkcnColors.textPrimary
                            : LkcnColors.textSecondary,
                      ),
                    ),
                    if (tab.badge != null) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: LkcnColors.accentRed,
                          borderRadius: BorderRadius.circular(LkcnRadius.xs),
                        ),
                        child: Text(
                          tab.badge.toString(),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 10, height: 1),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                AnimatedContainer(
                  duration: LkcnMotion.fast,
                  height: 3,
                  width: selected ? 18 : 0,
                  decoration: BoxDecoration(
                    color: LkcnColors.primary,
                    borderRadius: BorderRadius.circular(LkcnRadius.pill),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
