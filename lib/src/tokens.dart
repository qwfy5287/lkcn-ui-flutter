import 'package:flutter/material.dart';

/// LKCN UI 设计 Token
/// 对应 DESIGN.md 第 11 节 + WeChat lkcn-ui/styles/variables.wxss。
///
/// 命名约定遵循 Flutter 风格：`LkcnColors.primary`，而不是
/// `--lkcn-blue`。所有值以 logical pixel 为单位（不是 rpx）。
class LkcnColors {
  LkcnColors._();

  // —— 品牌 ——
  /// 瑞幸蓝，近似克莱因蓝（DESIGN.md 指定）
  static const Color primary = Color(0xFF002FA7);
  static const Color primaryHover = Color(0xFF001F7A);
  static const Color primaryLight = Color(0xFFEEF4FF);

  // —— 强调色 ——
  /// 价格 / 限时 / 红色标签
  static const Color accentRed = Color(0xFFE4372C);
  static const Color accentRedLight = Color(0xFFFFF2F0);
  /// 营销 CTA / 邀请有礼
  static const Color accentOrange = Color(0xFFFF6A3D);
  static const Color accentOrangeLight = Color(0xFFFFF5EE);
  /// 会员 / 等级
  static const Color accentGold = Color(0xFFC9A66B);
  static const Color accentGoldLight = Color(0xFFFBF5EB);
  /// 绿色成功态 / 即享页抹茶
  static const Color accentGreen = Color(0xFF2BB673);
  static const Color accentGreenLight = Color(0xFFEFF8F4);

  // —— 表面 ——
  static const Color pageBg = Color(0xFFF2F2F4);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFEAEAEA);
  static const Color borderLight = Color(0xFFF0F0F0);
  static const Color borderDark = Color(0xFFD0D0D0);
  static const Color disabledBg = Color(0xFFF0F0F0);
  static const Color mask = Color(0x80000000);

  // —— 文字 ——
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF8A8A8A);
  static const Color textTertiary = Color(0xFFB8B8B8);
  static const Color textPlaceholder = Color(0xFFCCCCCC);
  static const Color textInverse = Color(0xFFFFFFFF);

  // —— 场景化 ——
  static const Color coffeeBrownDark = Color(0xFF2A1810);
  static const Color coffeeBrown = Color(0xFF4A2F1E);
  static const Color coffeeBrownLight = Color(0xFF7A4E2E);
  static const Color greetingBg = Color(0xFF2F2A28);
}

/// 圆角规范
class LkcnRadius {
  LkcnRadius._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;
}

/// 间距规范（8 的倍数体系）
class LkcnSpacing {
  LkcnSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  /// 页面水平安全边距
  static const double pagePadding = 16;
  static const double cardPadding = 16;
  static const double cardGap = 12;
}

/// 字号 / 字重
class LkcnTypo {
  LkcnTypo._();

  // —— 字号 ——
  static const double fontXs = 10;
  static const double fontSm = 12;
  static const double fontMd = 14;
  static const double fontLg = 15;
  static const double fontXl = 17;
  static const double fontXxl = 20;

  static const double priceSm = 18;
  static const double priceLg = 24;

  // —— 字重 ——
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight heavy = FontWeight.w800;

  // —— 行高 ——
  static const double lineTight = 1.2;
  static const double lineNormal = 1.5;
  static const double lineRelaxed = 1.7;

  // —— 常用 TextStyle ——
  static const TextStyle display = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w900,
    color: Colors.white,
    height: lineTight,
  );
  static const TextStyle h1 = TextStyle(
    fontSize: 28,
    fontWeight: bold,
    color: LkcnColors.textPrimary,
  );
  static const TextStyle h2 = TextStyle(
    fontSize: 20,
    fontWeight: semibold,
    color: LkcnColors.textPrimary,
  );
  static const TextStyle h3 = TextStyle(
    fontSize: fontXl,
    fontWeight: semibold,
    color: LkcnColors.textPrimary,
  );
  static const TextStyle body = TextStyle(
    fontSize: fontMd,
    fontWeight: regular,
    color: LkcnColors.textPrimary,
  );
  static const TextStyle bodySecondary = TextStyle(
    fontSize: 13,
    fontWeight: regular,
    color: LkcnColors.textSecondary,
  );
  static const TextStyle caption = TextStyle(
    fontSize: fontSm,
    fontWeight: regular,
    color: LkcnColors.textTertiary,
  );
}

/// 动画 duration / curve
class LkcnMotion {
  LkcnMotion._();
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 450);
  static const Curve ease = Curves.easeInOut;
  static const Curve bounce = Cubic(0.34, 1.56, 0.64, 1);
}

/// 阴影
class LkcnShadow {
  LkcnShadow._();
  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 1),
      blurRadius: 4,
    ),
  ];
  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x14000000),
      offset: Offset(0, 2),
      blurRadius: 8,
    ),
  ];
}
