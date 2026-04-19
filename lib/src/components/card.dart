import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnCard — 对应 lkcn-card 小程序组件
///
/// 白底圆角卡片容器，支持标题栏、右侧操作、底部 slot、阴影 / 边框。
class LkcnCard extends StatelessWidget {
  const LkcnCard({
    super.key,
    required this.child,
    this.title,
    this.extra,
    this.footer,
    this.shadow = false,
    this.border = false,
    this.padding = true,
    this.radius,
    this.onTap,
    this.onExtraTap,
  });

  final Widget child;
  final String? title;
  final String? extra;
  final Widget? footer;
  final bool shadow;
  final bool border;

  /// true = 16pt padding, false = 0, 或传 EdgeInsets 精确控制
  final Object padding;

  /// 自定义圆角，默认 12
  final double? radius;

  final VoidCallback? onTap;
  final VoidCallback? onExtraTap;

  @override
  Widget build(BuildContext context) {
    final r = radius ?? LkcnRadius.md;
    final pad = padding is EdgeInsets
        ? padding as EdgeInsets
        : (padding == true ? const EdgeInsets.all(LkcnSpacing.cardPadding) : EdgeInsets.zero);

    Widget inner = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null || extra != null)
          Padding(
            padding: const EdgeInsets.only(bottom: LkcnSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: LkcnTypo.bold,
                      color: LkcnColors.textPrimary,
                    ),
                  ),
                ),
                if (extra != null)
                  GestureDetector(
                    onTap: onExtraTap,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          extra!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: LkcnColors.textSecondary,
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            size: 14, color: LkcnColors.textSecondary),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        child,
        if (footer != null)
          Padding(
            padding: const EdgeInsets.only(top: LkcnSpacing.md),
            child: footer,
          ),
      ],
    );

    final body = Container(
      padding: pad,
      decoration: BoxDecoration(
        color: LkcnColors.cardBg,
        borderRadius: BorderRadius.circular(r),
        border: border ? Border.all(color: LkcnColors.borderLight) : null,
        boxShadow: shadow ? LkcnShadow.sm : null,
      ),
      child: inner,
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(r),
          child: body,
        ),
      );
    }
    return body;
  }
}
