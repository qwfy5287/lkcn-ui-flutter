import 'package:flutter/material.dart';
import '../tokens.dart';

enum LkcnLevelTheme { gold, blue, brown }

/// LkcnLevelCard — 对应 lkcn-level-card 小程序组件
///
/// 「我的」页面等级卡：等级名 + 积分 + 进度条 + 升级提示 + 到期时间。
/// 默认金色主题，模拟瑞幸小金鹿 + 麦穗的尊享感。
class LkcnLevelCard extends StatelessWidget {
  const LkcnLevelCard({
    super.key,
    this.level,
    this.levelName = '',
    this.points = 0,
    this.pointsLabel = '积分',
    this.expiry,
    this.theme = LkcnLevelTheme.gold,
    this.showProgress = true,
    this.progressPercent = 0,
    this.hint,
    this.onHintTap,
  });

  final int? level;
  final String levelName;
  final Object points;

  /// 积分单位，如「小蓝豆」
  final String pointsLabel;
  final String? expiry;
  final LkcnLevelTheme theme;
  final bool showProgress;

  /// 0-100
  final double progressPercent;
  final String? hint;
  final VoidCallback? onHintTap;

  @override
  Widget build(BuildContext context) {
    final grad = _gradient();
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: grad,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(LkcnRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (level != null) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(LkcnRadius.xs),
                  ),
                  child: Text(
                    'Lv$level',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: LkcnTypo.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                levelName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: LkcnTypo.bold,
                ),
              ),
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$points',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      pointsLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (showProgress) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(LkcnRadius.pill),
              child: LinearProgressIndicator(
                value: (progressPercent / 100).clamp(0, 1),
                minHeight: 6,
                backgroundColor: Colors.white.withValues(alpha: 0.25),
                valueColor: const AlwaysStoppedAnimation(Colors.white),
              ),
            ),
          ],
          if (hint != null) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: onHintTap,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hint!,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  if (onHintTap != null)
                    const Icon(Icons.chevron_right,
                        size: 14, color: Colors.white),
                ],
              ),
            ),
          ],
          if (expiry != null) ...[
            const SizedBox(height: 4),
            Text(
              expiry!,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<Color> _gradient() => switch (theme) {
        LkcnLevelTheme.gold => [
            const Color(0xFFE0C389),
            const Color(0xFFC9A66B),
            const Color(0xFFA07A3C),
          ],
        LkcnLevelTheme.blue => [
            const Color(0xFF4A7BE0),
            LkcnColors.primary,
          ],
        LkcnLevelTheme.brown => [
            const Color(0xFF7A4E2E),
            const Color(0xFF2A1810),
          ],
      };
}
