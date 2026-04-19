import 'package:flutter/material.dart';
import '../tokens.dart';
import 'price.dart';
import 'stepper.dart';
import 'tag.dart';

enum LkcnProductBadgeColor { blue, orange, green, red }

/// LkcnProductCard — 对应 lkcn-product-card 小程序组件
///
/// 瑞幸菜单商品卡：左图 + 右信息（标题 / 标签条 / 描述 / 价格 / 加购）。
/// 标签条支持「全球销量第一」「IIAC 金奖」等彩色小标签。
class LkcnProductCard extends StatelessWidget {
  const LkcnProductCard({
    super.key,
    this.image,
    this.imageWidget,
    required this.title,
    this.tags = const [],
    this.desc,
    required this.price,
    this.originalPrice,
    this.pricePrefix,
    this.badge,
    this.badgeColor = LkcnProductBadgeColor.red,
    this.quantity = 0,
    this.onTap,
    this.onAdd,
    this.onMinus,
    this.onQuantityChanged,
  });

  /// 商品图 URL（优先于 imageWidget）
  final String? image;

  /// 自定义图（CustomPainter 产出等）
  final Widget? imageWidget;

  final String title;
  final List<String> tags;
  final String? desc;
  final Object price;
  final Object? originalPrice;

  /// 价格前缀：「一口价」「预估到手」
  final String? pricePrefix;

  /// 图上角标：「新品」「回归」
  final String? badge;
  final LkcnProductBadgeColor badgeColor;

  /// 加购数量；传 0 显示单 + 按钮，>0 显示 stepper
  final int quantity;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;
  final VoidCallback? onMinus;
  final ValueChanged<int>? onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _image(),
            const SizedBox(width: 12),
            Expanded(child: _info()),
          ],
        ),
      ),
    );
  }

  Widget _image() {
    final img = imageWidget ??
        (image != null
            ? (image!.startsWith('http')
                ? Image.network(image!, fit: BoxFit.cover)
                : Image.asset(image!, fit: BoxFit.cover))
            : Container(color: LkcnColors.pageBg));

    return SizedBox(
      width: 96,
      height: 96,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(LkcnRadius.md),
            child: SizedBox(width: 96, height: 96, child: img),
          ),
          if (badge != null)
            Positioned(
              left: 0,
              top: 28,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _badgeColor(),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(4),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: LkcnTypo.bold,
                    height: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _info() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: LkcnTypo.bold,
            color: LkcnColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (tags.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: tags
                .map((t) => LkcnTag(
                      text: t,
                      type: LkcnTagType.light,
                      color: LkcnTagColor.gold,
                      size: LkcnTagSize.small,
                    ))
                .toList(),
          ),
        ],
        if (desc != null) ...[
          const SizedBox(height: 6),
          Text(
            desc!,
            style: const TextStyle(
              fontSize: 11,
              color: LkcnColors.textSecondary,
              height: 1.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: LkcnPrice(
                value: price,
                original: originalPrice,
                prefix: pricePrefix,
              ),
            ),
            LkcnStepper(
              value: quantity,
              onChanged: onQuantityChanged,
              onAdd: onAdd,
              onMinus: onMinus,
            ),
          ],
        ),
      ],
    );
  }

  Color _badgeColor() => switch (badgeColor) {
        LkcnProductBadgeColor.blue => LkcnColors.primary,
        LkcnProductBadgeColor.orange => LkcnColors.accentOrange,
        LkcnProductBadgeColor.green => LkcnColors.accentGreen,
        LkcnProductBadgeColor.red => LkcnColors.accentRed,
      };
}
