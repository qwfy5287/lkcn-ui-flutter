import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnSegment — 对应 lkcn-segment 小程序组件
///
/// 用于「自提 / 外送」「到店 / 外卖」等二选一场景。默认圆角胶囊。
class LkcnSegment extends StatelessWidget {
  const LkcnSegment({
    super.key,
    required this.items,
    this.active = 0,
    this.round = true,
    this.onChange,
  });

  /// 选项列表（字符串）
  final List<String> items;
  final int active;
  final bool round;
  final ValueChanged<int>? onChange;

  @override
  Widget build(BuildContext context) {
    final radius = round ? LkcnRadius.pill : LkcnRadius.sm;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: LkcnColors.pageBg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(items.length, (i) {
          final selected = i == active;
          return GestureDetector(
            onTap: () {
              if (!selected) onChange?.call(i);
            },
            child: AnimatedContainer(
              duration: LkcnMotion.fast,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: selected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(radius),
                boxShadow: selected ? LkcnShadow.sm : null,
              ),
              child: Text(
                items[i],
                style: TextStyle(
                  fontSize: 13,
                  color: selected ? LkcnColors.textPrimary : LkcnColors.textSecondary,
                  fontWeight: selected ? LkcnTypo.bold : LkcnTypo.medium,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
