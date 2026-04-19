import 'package:flutter/material.dart';
import '../tokens.dart';

enum LkcnAvatarSize { small, medium, large }

enum LkcnAvatarShape { circle, square }

/// LkcnAvatar — 对应 lkcn-avatar 小程序组件
///
/// 支持图片、文字回退、右下角等级徽标。
class LkcnAvatar extends StatelessWidget {
  const LkcnAvatar({
    super.key,
    this.src,
    this.text,
    this.size = LkcnAvatarSize.medium,
    this.shape = LkcnAvatarShape.circle,
    this.level,
    this.onTap,
  });

  /// 头像图 URL（支持网络或 asset）
  final String? src;

  /// 文字头像（src 为空时使用）
  final String? text;

  final LkcnAvatarSize size;
  final LkcnAvatarShape shape;

  /// 等级标识，如 "Lv3"；非空时显示右下角徽标
  final String? level;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = switch (size) {
      LkcnAvatarSize.small => 32.0,
      LkcnAvatarSize.medium => 48.0,
      LkcnAvatarSize.large => 64.0,
    };

    Widget body;
    if (src != null && src!.isNotEmpty) {
      body = src!.startsWith('http')
          ? Image.network(src!, width: s, height: s, fit: BoxFit.cover)
          : Image.asset(src!, width: s, height: s, fit: BoxFit.cover);
    } else {
      body = Container(
        width: s,
        height: s,
        color: LkcnColors.primaryLight,
        alignment: Alignment.center,
        child: Text(
          (text ?? '').isEmpty ? '' : text!.characters.first,
          style: TextStyle(
            color: LkcnColors.primary,
            fontSize: s * 0.42,
            fontWeight: LkcnTypo.bold,
          ),
        ),
      );
    }

    final shaped = shape == LkcnAvatarShape.circle
        ? ClipOval(child: body)
        : ClipRRect(borderRadius: BorderRadius.circular(LkcnRadius.sm), child: body);

    Widget content = SizedBox(width: s, height: s, child: shaped);

    if (level != null && level!.isNotEmpty) {
      content = Stack(
        clipBehavior: Clip.none,
        children: [
          content,
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: LkcnColors.accentGold,
                borderRadius: BorderRadius.circular(LkcnRadius.xs),
                border: Border.all(color: Colors.white, width: 1),
              ),
              child: Text(
                level!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: LkcnTypo.bold,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (onTap != null) {
      content = GestureDetector(onTap: onTap, child: content);
    }
    return content;
  }
}
