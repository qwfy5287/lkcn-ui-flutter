# Changelog

本仓库遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/)。
MAJOR.MINOR 与 npm 包 `lkcn-ui` 对齐，PATCH 独立。

## 0.1.0 — 2026-04-19

### 首次发布

完成 22 个组件的 Flutter 实现，双端 API 语义对齐。

**新增**

- Design Token：`LkcnColors` / `LkcnRadius` / `LkcnSpacing` / `LkcnTypo` / `LkcnMotion` / `LkcnShadow`
- 原子组件：`LkcnButton` · `LkcnTag` · `LkcnPrice` · `LkcnBadge` · `LkcnAvatar`
- 交互组件：`LkcnSearchBar` · `LkcnSegment` · `LkcnStepper` · `LkcnTabs` · `LkcnTabbar`
- 容器组件：`LkcnCard` · `LkcnGrid` · `LkcnSwiper` · `LkcnNoticeBar` · `LkcnLocationBar` · `LkcnFloatingButton` · `LkcnCategorySidebar`
- 业务组件：`LkcnProductCard` · `LkcnCouponScroll` · `LkcnPromoCard` · `LkcnLevelCard` · `LkcnMembershipPlan`
- `example/` 独立演示 app，每个组件对应一个 demo 页
- 双端共享 `doc/DESIGN.md` 设计规范
