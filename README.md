<p align="center">
  <img src="https://img.shields.io/pub/v/lkcn_ui?color=002FA7&label=pub.dev" alt="pub version" />
  <img src="https://img.shields.io/github/license/qwfy5287/lkcn-ui-flutter" alt="license" />
  <img src="https://img.shields.io/github/stars/qwfy5287/lkcn-ui-flutter?style=social" alt="stars" />
</p>

<h1 align="center">LKCN UI — Flutter</h1>

<p align="center">☕ 瑞幸风格 Flutter 组件库 · Luckin Coffee Style Flutter UI Kit</p>

<p align="center">
  <a href="https://github.com/qwfy5287/lkcn-ui">微信小程序版</a> ·
  <a href="./doc/DESIGN.md">设计文档</a> ·
  <a href="./CHANGELOG.md">更新日志</a>
</p>

---

## 🌏 双端对照

| 平台 | 包名 | 仓库 |
|---|---|---|
| 微信小程序 | [`lkcn-ui`](https://www.npmjs.com/package/lkcn-ui) | [qwfy5287/lkcn-ui](https://github.com/qwfy5287/lkcn-ui) |
| Flutter | [`lkcn_ui`](https://pub.dev/packages/lkcn_ui) | [qwfy5287/lkcn-ui-flutter](https://github.com/qwfy5287/lkcn-ui-flutter)（本仓） |

两端共享同一份 [设计文档](./doc/DESIGN.md)，版本号保持 `MAJOR.MINOR` 对齐。

## ✨ 特性

- 🎨 **瑞幸设计语言** — 从瑞幸咖啡小程序提炼的完整 Design Token（色彩 / 字体 / 间距 / 圆角）
- 📦 **按需引入** — 单一 barrel 或按文件 import 均可
- 🛠 **零第三方依赖** — 仅依赖 Flutter SDK，无需其他包
- 🎯 **Dart null-safety** — 完整类型注解
- 📖 **可运行 example** — `example/` 目录独立 Flutter app 演示每个组件
- 🌗 **Material 3** — 与系统主题无缝整合

## 📦 安装

在 `pubspec.yaml` 中添加：

```yaml
dependencies:
  lkcn_ui: ^0.1.0
```

或从 git 直接引用（发布前）：

```yaml
dependencies:
  lkcn_ui:
    git:
      url: https://github.com/qwfy5287/lkcn-ui-flutter.git
      ref: main
```

## 🚀 快速上手

```dart
import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';

class MenuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LkcnColors.pageBg,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 商品卡片
          LkcnProductCard(
            image: 'https://example.com/coconut-latte.png',
            title: '生椰拿铁',
            tags: const ['全球销量第一', 'IIAC 金奖'],
            price: 9.9,
            originalPrice: 32,
            pricePrefix: '预估到手',
            badge: '新品',
            onAdd: () {},
          ),

          // 价格
          const LkcnPrice(value: 9.9, original: 32, prefix: '预估到手'),

          // 按钮
          LkcnButton.cta(
            text: '立即开通连续包月 ¥9.9',
            size: LkcnButtonSize.large,
            block: true,
            round: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
```

## 📋 组件列表（22 个）

| 分类 | 组件 | 说明 |
|---|---|---|
| **原子** | `LkcnButton` | 按钮 · primary / cta / gold / secondary / text / default |
| | `LkcnTag` | 标签 · filled / outlined / light / plain × 5 色 |
| | `LkcnPrice` | 价格三段式 · 到手价 + 原价 + 前缀 |
| | `LkcnBadge` | 徽标 · 数字 / 文字 / 小红点 + max 溢出 |
| | `LkcnAvatar` | 头像 · 图片 / 文字 fallback + 等级角标 |
| **交互** | `LkcnSearchBar` | 胶囊搜索框 + 清除/取消 |
| | `LkcnSegment` | 分段切换 · 自提 / 外送 |
| | `LkcnStepper` | 加购步进器 · 折叠 / 展开两态 |
| | `LkcnTabs` | 下划线式分页切换 |
| | `LkcnTabbar` | 底部导航栏 · safe-area + badge |
| **容器** | `LkcnCard` | 白底圆角卡片 · title / extra / footer |
| | `LkcnGrid` | 宫格导航 · 3/4/5 列 + badge/dot |
| | `LkcnSwiper` | 轮播图 · 胶囊指示器 |
| | `LkcnNoticeBar` | 通知栏 · blue / orange / gold / default |
| | `LkcnLocationBar` | 门店定位栏 |
| | `LkcnFloatingButton` | 浮动球 · AI Lucky / 购物车 |
| | `LkcnCategorySidebar` | 左侧品类导航 · tag + dot |
| **业务** | `LkcnProductCard` | 商品卡片 · 图 + 标签组 + 三段价 + 加购 |
| | `LkcnCouponScroll` | 横滑优惠券栏 · 红色票据样式 |
| | `LkcnPromoCard` | 促销卡 · horizontal / vertical / banner |
| | `LkcnLevelCard` | 等级卡 · 积分 + 进度 + 3 主题 |
| | `LkcnMembershipPlan` | 会员方案选择器 + 订阅 CTA |

## 🎨 Design Token

```dart
import 'package:lkcn_ui/lkcn_ui.dart';

// 颜色
LkcnColors.primary          // 瑞幸蓝 #002FA7
LkcnColors.accentRed        // 价格 / 限时
LkcnColors.accentOrange     // 营销 CTA
LkcnColors.accentGold       // 会员 / 等级

// 圆角
LkcnRadius.sm / md / lg / pill

// 间距
LkcnSpacing.xs / sm / md / lg / xl / xxl

// 字体
LkcnTypo.h1 / h2 / body / caption / display
```

详见 [`lib/src/tokens.dart`](./lib/src/tokens.dart) 与 [`doc/DESIGN.md`](./doc/DESIGN.md)。

## 🏗 项目结构

```
lkcn-ui-flutter/
├── lib/
│   ├── lkcn_ui.dart              # barrel · 对外暴露的 API
│   └── src/
│       ├── tokens.dart           # Design Token
│       └── components/           # 22 个组件源码
├── example/                      # 可运行的示例 app
│   ├── lib/
│   │   ├── main.dart             # 索引页
│   │   └── demos/                # 每个组件对应一个 demo 文件
│   └── pubspec.yaml
├── test/                         # 单元 / widget 测试
├── doc/
│   └── DESIGN.md                 # 设计规范（与小程序版共享）
├── CHANGELOG.md
├── LICENSE                       # MIT
├── README.md
└── pubspec.yaml
```

## 🏃 运行示例

```bash
cd example
flutter pub get
flutter run
```

## 🤝 参与贡献

欢迎 PR。开发流程：

```bash
# 1. Clone
git clone https://github.com/qwfy5287/lkcn-ui-flutter.git
cd lkcn-ui-flutter

# 2. 安装依赖
flutter pub get

# 3. 在 lib/src/components/ 下开发或修改组件
#    在 example/lib/demos/ 下同步更新 demo

# 4. 检查
flutter analyze
(cd example && flutter analyze)

# 5. 提 PR
```

## 📄 License

[MIT](./LICENSE) © LKCN UI Contributors

---

<p align="center">
  <sub>灵感来源于瑞幸咖啡小程序的优秀设计，本项目与瑞幸咖啡品牌无隶属关系。</sub>
</p>
