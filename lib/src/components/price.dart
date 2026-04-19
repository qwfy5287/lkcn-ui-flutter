import 'package:flutter/material.dart';
import '../tokens.dart';

enum LkcnPriceSize { normal, large }

/// LkcnPrice — 对应 lkcn-price 小程序组件
///
/// 将价格拆分为「前缀 + 符号 + 整数 + 小数 + 原价（划线）」五部分渲染，
/// 实现瑞幸常见的三段式：¥9.9 预估到手 / 面价 ¥20。
/// 整数字号大，小数字号小；原价灰色划线。
class LkcnPrice extends StatelessWidget {
  const LkcnPrice({
    super.key,
    required this.value,
    this.original,
    this.prefix,
    this.symbol = '¥',
    this.size = LkcnPriceSize.normal,
    this.decimals = -1,
    this.color,
    this.suffix,
  });

  /// 当前价：可传 num 或 String
  final Object value;

  /// 原价（划线价）
  final Object? original;

  /// 前缀文案，如「预估到手」「一口价」「会员价」
  final String? prefix;

  final String symbol;
  final LkcnPriceSize size;

  /// -1 = 自动（有小数则显示）；>=0 强制保留位数
  final int decimals;

  /// 价格色；null 时使用 accentRed
  final Color? color;

  /// 右侧附加（如信息图标）
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final fg = color ?? LkcnColors.accentRed;
    final large = size == LkcnPriceSize.large;
    final integerSize = large ? 28.0 : 20.0;
    final decimalSize = large ? 16.0 : 13.0;
    final symbolSize = large ? 14.0 : 12.0;

    final (intPart, decPart) = _split();

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (prefix != null) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 3, right: 4),
            child: Text(
              prefix!,
              style: TextStyle(fontSize: 11, color: fg),
            ),
          ),
        ],
        Padding(
          padding: EdgeInsets.only(bottom: large ? 4 : 2),
          child: Text(
            symbol,
            style: TextStyle(
              fontSize: symbolSize,
              fontWeight: LkcnTypo.bold,
              color: fg,
              height: 1,
            ),
          ),
        ),
        Text(
          intPart,
          style: TextStyle(
            fontSize: integerSize,
            fontWeight: FontWeight.w900,
            color: fg,
            height: 1,
          ),
        ),
        if (decPart.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: large ? 2 : 1),
            child: Text(
              '.$decPart',
              style: TextStyle(
                fontSize: decimalSize,
                fontWeight: LkcnTypo.bold,
                color: fg,
                height: 1,
              ),
            ),
          ),
        if (original != null) ...[
          const SizedBox(width: 6),
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(
              '$symbol$original',
              style: const TextStyle(
                fontSize: 11,
                color: LkcnColors.textTertiary,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ),
        ],
        if (suffix != null) ...[
          const SizedBox(width: 4),
          suffix!,
        ],
      ],
    );
  }

  (String, String) _split() {
    final v = double.tryParse(value.toString()) ?? 0;
    String str;
    if (decimals >= 0) {
      str = v.toStringAsFixed(decimals);
    } else {
      str = v == v.truncateToDouble() ? v.toStringAsFixed(0) : v.toString();
    }
    final parts = str.split('.');
    return (parts[0], parts.length > 1 ? parts[1] : '');
  }
}
