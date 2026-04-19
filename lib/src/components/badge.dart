import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnBadge — 对应 lkcn-badge 小程序组件
///
/// 两种用法：
/// 1. `LkcnBadge(content: 11, child: ...)` — 徽标包裹子元素，右上角显示数字
/// 2. `LkcnBadge.dot(child: ...)` — 小红点
/// 3. `LkcnBadge(content: '新品')` — 独立徽标，直接作为标签使用
class LkcnBadge extends StatelessWidget {
  const LkcnBadge({
    super.key,
    this.content,
    this.child,
    this.dot = false,
    this.max = 99,
    this.offset = const Offset(-6, -6),
    this.color,
  });

  const LkcnBadge.dot({super.key, this.child, this.offset = const Offset(-2, -2), this.color})
      : content = null,
        dot = true,
        max = 99;

  /// 显示内容，可为 int 或 String
  final Object? content;

  /// 被包裹的子元素。null 时独立渲染
  final Widget? child;

  final bool dot;
  final int max;
  final Offset offset;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final bg = color ?? LkcnColors.accentRed;
    final display = _display();

    if (child == null) {
      return _renderBadge(bg, display);
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child!,
        Positioned(
          right: offset.dx,
          top: offset.dy,
          child: _renderBadge(bg, display),
        ),
      ],
    );
  }

  Widget _renderBadge(Color bg, String display) {
    if (dot) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 1),
        ),
      );
    }

    return Container(
      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(LkcnRadius.pill),
        border: child != null ? Border.all(color: Colors.white, width: 1) : null,
      ),
      alignment: Alignment.center,
      child: Text(
        display,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: LkcnTypo.bold,
          height: 1,
        ),
      ),
    );
  }

  String _display() {
    if (content == null) return '';
    if (content is num && (content as num) > max) return '$max+';
    return content.toString();
  }
}
