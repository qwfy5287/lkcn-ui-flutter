/// LKCN UI — 瑞幸风格 Flutter 组件库
///
/// 对标 npm 包 `lkcn-ui`（微信小程序版），提供 22 个同名组件的 Flutter 实现。
/// 设计 token 源自瑞幸咖啡小程序的视觉语言（参见 `doc/DESIGN.md`）。
///
/// 用法：
/// ```dart
/// import 'package:lkcn_ui/lkcn_ui.dart';
///
/// LkcnButton.primary(text: '立即购买', onTap: () {})
/// ```
library;

// —— 设计 Token ——
export 'src/tokens.dart';

// —— 原子组件 ——
export 'src/components/avatar.dart';
export 'src/components/badge.dart';
export 'src/components/button.dart';
export 'src/components/price.dart';
export 'src/components/tag.dart';

// —— 交互 ——
export 'src/components/search_bar.dart';
export 'src/components/segment.dart';
export 'src/components/stepper.dart';
export 'src/components/tabs.dart';
export 'src/components/tabbar.dart';

// —— 布局 / 容器 ——
export 'src/components/card.dart';
export 'src/components/category_sidebar.dart';
export 'src/components/floating_button.dart';
export 'src/components/grid.dart';
export 'src/components/location_bar.dart';
export 'src/components/notice_bar.dart';
export 'src/components/swiper.dart';

// —— 业务复合 ——
export 'src/components/coupon_scroll.dart';
export 'src/components/level_card.dart';
export 'src/components/membership_plan.dart';
export 'src/components/product_card.dart';
export 'src/components/promo_card.dart';
