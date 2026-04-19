import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnFloatingButton — 对应 lkcn-floating-button 小程序组件
///
/// 菜单 / 即享页面的「AI Lucky」「购物车」浮动球。应该放置在 Stack
/// 顶层或使用 Positioned 定位。
class LkcnFloatingButton extends StatelessWidget {
  const LkcnFloatingButton({
    super.key,
    this.icon,
    this.text,
    this.size = 56,
    this.color,
    this.onTap,
    this.badge,
  });

  final Widget? icon;
  final String? text;
  final double size;
  final Color? color;
  final VoidCallback? onTap;

  /// 右上角数字徽标
  final Object? badge;

  @override
  Widget build(BuildContext context) {
    Widget child;
    if (icon != null) {
      child = IconTheme(
        data: IconThemeData(color: Colors.white, size: size * 0.5),
        child: icon!,
      );
    } else if (text != null) {
      child = Text(
        text!,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: LkcnTypo.bold,
        ),
      );
    } else {
      child = const SizedBox.shrink();
    }

    Widget body = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? LkcnColors.primary,
        shape: BoxShape.circle,
        boxShadow: LkcnShadow.md,
      ),
      alignment: Alignment.center,
      child: child,
    );

    if (badge != null) {
      body = Stack(
        clipBehavior: Clip.none,
        children: [
          body,
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: LkcnColors.accentRed,
                borderRadius: BorderRadius.circular(LkcnRadius.pill),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(
                badge.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: LkcnTypo.bold,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(onTap: onTap, child: body);
  }
}
