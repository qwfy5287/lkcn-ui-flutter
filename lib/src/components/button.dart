import 'package:flutter/material.dart';
import '../tokens.dart';

/// 按钮类型
enum LkcnButtonType { primary, cta, secondary, text, gold, defaultType }

/// 按钮尺寸
enum LkcnButtonSize { small, medium, large }

/// LkcnButton — 对应 lkcn-button 小程序组件
///
/// 支持 primary / cta / secondary / text / gold / default 六种语义，
/// 配合 [block]、[round]、[plain] 可组合出瑞幸主 CTA（蓝填充）、
/// 营销 CTA（橙填充）、胶囊按钮、描边按钮等形态。
class LkcnButton extends StatelessWidget {
  const LkcnButton({
    super.key,
    required this.text,
    this.onTap,
    this.type = LkcnButtonType.defaultType,
    this.size = LkcnButtonSize.medium,
    this.block = false,
    this.round = false,
    this.plain = false,
    this.disabled = false,
    this.loading = false,
    this.icon,
  });

  /// 蓝色主 CTA
  const LkcnButton.primary({
    super.key,
    required this.text,
    this.onTap,
    this.size = LkcnButtonSize.medium,
    this.block = false,
    this.round = false,
    this.plain = false,
    this.disabled = false,
    this.loading = false,
    this.icon,
  }) : type = LkcnButtonType.primary;

  /// 橙色营销 CTA
  const LkcnButton.cta({
    super.key,
    required this.text,
    this.onTap,
    this.size = LkcnButtonSize.medium,
    this.block = false,
    this.round = false,
    this.plain = false,
    this.disabled = false,
    this.loading = false,
    this.icon,
  }) : type = LkcnButtonType.cta;

  /// 金色会员 CTA
  const LkcnButton.gold({
    super.key,
    required this.text,
    this.onTap,
    this.size = LkcnButtonSize.medium,
    this.block = false,
    this.round = false,
    this.plain = false,
    this.disabled = false,
    this.loading = false,
    this.icon,
  }) : type = LkcnButtonType.gold;

  final String text;
  final VoidCallback? onTap;
  final LkcnButtonType type;
  final LkcnButtonSize size;
  final bool block;
  final bool round;
  final bool plain;
  final bool disabled;
  final bool loading;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final spec = _buildSpec();
    final height = _heightFor(size);
    final padding = _paddingFor(size);
    final fontSize = _fontSizeFor(size);
    final radius = round
        ? LkcnRadius.pill
        : (size == LkcnButtonSize.small ? LkcnRadius.xs : LkcnRadius.sm);

    Widget child = Row(
      mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading) ...[
          SizedBox(
            width: fontSize + 2,
            height: fontSize + 2,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(spec.fg),
            ),
          ),
          const SizedBox(width: LkcnSpacing.sm),
        ] else if (icon != null) ...[
          IconTheme(
            data: IconThemeData(color: spec.fg, size: fontSize + 2),
            child: icon!,
          ),
          const SizedBox(width: LkcnSpacing.xs),
        ],
        Text(
          text,
          style: TextStyle(
            color: spec.fg,
            fontSize: fontSize,
            fontWeight:
                size == LkcnButtonSize.large ? LkcnTypo.semibold : LkcnTypo.medium,
            height: 1,
          ),
        ),
      ],
    );

    final effectiveOnTap = (disabled || loading) ? null : onTap;

    return Opacity(
      opacity: disabled ? 0.4 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: effectiveOnTap,
          borderRadius: BorderRadius.circular(radius),
          child: AnimatedContainer(
            duration: LkcnMotion.fast,
            height: height,
            padding: padding,
            constraints: block ? null : null,
            decoration: BoxDecoration(
              color: spec.bg,
              borderRadius: BorderRadius.circular(radius),
              border: spec.border == null
                  ? null
                  : Border.all(color: spec.border!, width: 1),
            ),
            alignment: Alignment.center,
            child: block ? SizedBox(width: double.infinity, child: Center(child: child)) : child,
          ),
        ),
      ),
    );
  }

  _Spec _buildSpec() {
    switch (type) {
      case LkcnButtonType.primary:
        return plain
            ? _Spec(bg: Colors.transparent, fg: LkcnColors.primary, border: LkcnColors.primary)
            : _Spec(bg: LkcnColors.primary, fg: LkcnColors.textInverse);
      case LkcnButtonType.cta:
        return plain
            ? _Spec(bg: Colors.transparent, fg: LkcnColors.accentOrange, border: LkcnColors.accentOrange)
            : _Spec(bg: LkcnColors.accentOrange, fg: LkcnColors.textInverse);
      case LkcnButtonType.secondary:
        return plain
            ? _Spec(bg: Colors.transparent, fg: LkcnColors.textPrimary, border: LkcnColors.borderDark)
            : _Spec(bg: LkcnColors.pageBg, fg: LkcnColors.textPrimary);
      case LkcnButtonType.text:
        return _Spec(bg: Colors.transparent, fg: LkcnColors.primary);
      case LkcnButtonType.gold:
        return _Spec(bg: LkcnColors.accentGold, fg: LkcnColors.textInverse);
      case LkcnButtonType.defaultType:
        return _Spec(bg: LkcnColors.cardBg, fg: LkcnColors.textPrimary, border: LkcnColors.borderDark);
    }
  }

  double _heightFor(LkcnButtonSize s) => switch (s) {
        LkcnButtonSize.small => 28,
        LkcnButtonSize.medium => 36,
        LkcnButtonSize.large => 44,
      };

  EdgeInsets _paddingFor(LkcnButtonSize s) => switch (s) {
        LkcnButtonSize.small => const EdgeInsets.symmetric(horizontal: 10),
        LkcnButtonSize.medium => const EdgeInsets.symmetric(horizontal: 16),
        LkcnButtonSize.large => const EdgeInsets.symmetric(horizontal: 24),
      };

  double _fontSizeFor(LkcnButtonSize s) => switch (s) {
        LkcnButtonSize.small => 12,
        LkcnButtonSize.medium => 14,
        LkcnButtonSize.large => 15,
      };
}

class _Spec {
  _Spec({required this.bg, required this.fg, this.border});
  final Color bg;
  final Color fg;
  final Color? border;
}
