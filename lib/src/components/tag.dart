import 'package:flutter/material.dart';
import '../tokens.dart';

enum LkcnTagType { filled, outlined, light, plain }

enum LkcnTagSize { small, medium, large }

enum LkcnTagColor { blue, orange, green, gold, red }

/// LkcnTag — 对应 lkcn-tag 小程序组件
///
/// 用于商品卡上的「全球销量第一」「IIAC 金奖」等小号彩色标签，
/// 以及菜单分类、促销标识等场景。
class LkcnTag extends StatelessWidget {
  const LkcnTag({
    super.key,
    required this.text,
    this.type = LkcnTagType.outlined,
    this.size = LkcnTagSize.medium,
    this.color = LkcnTagColor.blue,
    this.round = false,
    this.closable = false,
    this.onTap,
    this.onClose,
  });

  final String text;
  final LkcnTagType type;
  final LkcnTagSize size;
  final LkcnTagColor color;
  final bool round;
  final bool closable;
  final VoidCallback? onTap;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final palette = _palette(color);
    final (bg, fg, border) = switch (type) {
      LkcnTagType.filled => (palette.base, LkcnColors.textInverse, null),
      LkcnTagType.outlined => (Colors.transparent, palette.base, palette.base),
      LkcnTagType.light => (palette.light, palette.base, null),
      LkcnTagType.plain => (Colors.transparent, palette.base, null),
    };

    final (fontSize, padH, padV) = switch (size) {
      LkcnTagSize.small => (10.0, 4.0, 1.0),
      LkcnTagSize.medium => (11.0, 6.0, 2.0),
      LkcnTagSize.large => (12.0, 8.0, 3.0),
    };

    final radius = round ? LkcnRadius.pill : LkcnRadius.xs;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(radius),
          border: border == null ? null : Border.all(color: border, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                color: fg,
                fontSize: fontSize,
                fontWeight: LkcnTypo.medium,
                height: 1.2,
              ),
            ),
            if (closable) ...[
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onClose,
                child: Icon(Icons.close, size: fontSize, color: fg),
              ),
            ],
          ],
        ),
      ),
    );
  }

  _Palette _palette(LkcnTagColor c) => switch (c) {
        LkcnTagColor.blue => _Palette(LkcnColors.primary, LkcnColors.primaryLight),
        LkcnTagColor.orange => _Palette(LkcnColors.accentOrange, LkcnColors.accentOrangeLight),
        LkcnTagColor.green => _Palette(LkcnColors.accentGreen, LkcnColors.accentGreenLight),
        LkcnTagColor.gold => _Palette(LkcnColors.accentGold, LkcnColors.accentGoldLight),
        LkcnTagColor.red => _Palette(LkcnColors.accentRed, LkcnColors.accentRedLight),
      };
}

class _Palette {
  _Palette(this.base, this.light);
  final Color base;
  final Color light;
}
