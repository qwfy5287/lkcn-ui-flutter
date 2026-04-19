import 'package:flutter/material.dart';
import '../tokens.dart';

enum LkcnPromoLayout { horizontal, vertical, banner }

/// LkcnPromoCard — 对应 lkcn-promo-card 小程序组件
///
/// 首页「开卡立享」「自嘲熊周边」「卡皮巴拉玻璃杯」等促销卡。
/// 支持横向 / 竖向 / banner 三种布局。
class LkcnPromoCard extends StatelessWidget {
  const LkcnPromoCard({
    super.key,
    this.title,
    this.subtitle,
    this.image,
    this.imageWidget,
    this.bgColor,
    this.titleColor,
    this.subtitleColor,
    this.actionText,
    this.actionColor,
    this.layout = LkcnPromoLayout.horizontal,
    this.height,
    this.onTap,
    this.onActionTap,
  });

  final String? title;
  final String? subtitle;
  final String? image;
  final Widget? imageWidget;
  final Color? bgColor;
  final Color? titleColor;
  final Color? subtitleColor;
  final String? actionText;
  final Color? actionColor;
  final LkcnPromoLayout layout;

  /// banner 模式下使用，默认 120
  final double? height;

  final VoidCallback? onTap;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final bg = bgColor ?? LkcnColors.accentGoldLight;
    final tc = titleColor ?? LkcnColors.textPrimary;
    final sc = subtitleColor ?? LkcnColors.textSecondary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: layout == LkcnPromoLayout.banner ? (height ?? 120) : null,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(LkcnRadius.md),
        ),
        clipBehavior: Clip.antiAlias,
        child: switch (layout) {
          LkcnPromoLayout.horizontal => _horizontal(tc, sc),
          LkcnPromoLayout.vertical => _vertical(tc, sc),
          LkcnPromoLayout.banner => _banner(tc, sc),
        },
      ),
    );
  }

  Widget _horizontal(Color tc, Color sc) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Expanded(child: _texts(tc, sc, crossStart: true)),
          if (image != null || imageWidget != null) ...[
            const SizedBox(width: 8),
            SizedBox(width: 72, height: 72, child: _img()),
          ],
        ],
      ),
    );
  }

  Widget _vertical(Color tc, Color sc) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (image != null || imageWidget != null)
            SizedBox(height: 96, child: _img()),
          const SizedBox(height: 8),
          _texts(tc, sc, crossStart: true),
        ],
      ),
    );
  }

  Widget _banner(Color tc, Color sc) {
    return Stack(
      children: [
        if (image != null || imageWidget != null)
          Positioned.fill(child: _img(fit: BoxFit.cover)),
        Padding(
          padding: const EdgeInsets.all(16),
          child: _texts(tc, sc, crossStart: true),
        ),
      ],
    );
  }

  Widget _img({BoxFit fit = BoxFit.contain}) {
    if (imageWidget != null) return imageWidget!;
    if (image!.startsWith('http')) return Image.network(image!, fit: fit);
    return Image.asset(image!, fit: fit);
  }

  Widget _texts(Color tc, Color sc, {bool crossStart = true}) {
    return Column(
      crossAxisAlignment:
          crossStart ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title!,
            style: TextStyle(
              fontSize: 15,
              fontWeight: LkcnTypo.bold,
              color: tc,
            ),
            maxLines: 2,
          ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: TextStyle(fontSize: 12, color: sc, height: 1.3),
            maxLines: 2,
          ),
        ],
        if (actionText != null) ...[
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onActionTap ?? onTap,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: actionColor ?? LkcnColors.primary,
                borderRadius: BorderRadius.circular(LkcnRadius.pill),
              ),
              child: Text(
                actionText!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: LkcnTypo.bold,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
