import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';

import 'demos/avatar_badge_demo.dart';
import 'demos/button_demo.dart';
import 'demos/card_demo.dart';
import 'demos/category_sidebar_demo.dart';
import 'demos/coupon_demo.dart';
import 'demos/floating_button_demo.dart';
import 'demos/grid_demo.dart';
import 'demos/level_card_demo.dart';
import 'demos/location_bar_demo.dart';
import 'demos/membership_plan_demo.dart';
import 'demos/notice_bar_demo.dart';
import 'demos/price_demo.dart';
import 'demos/product_card_demo.dart';
import 'demos/promo_card_demo.dart';
import 'demos/search_bar_demo.dart';
import 'demos/segment_demo.dart';
import 'demos/stepper_demo.dart';
import 'demos/swiper_demo.dart';
import 'demos/tabbar_demo.dart';
import 'demos/tabs_demo.dart';
import 'demos/tag_demo.dart';

void main() => runApp(const LkcnUiExampleApp());

class LkcnUiExampleApp extends StatelessWidget {
  const LkcnUiExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LKCN UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: LkcnColors.primary,
          primary: LkcnColors.primary,
        ),
        scaffoldBackgroundColor: LkcnColors.pageBg,
        useMaterial3: true,
      ),
      home: const _IndexPage(),
    );
  }
}

class _DemoEntry {
  const _DemoEntry(this.category, this.name, this.desc, this.builder);
  final String category;
  final String name;
  final String desc;
  final WidgetBuilder builder;
}

const _demos = <_DemoEntry>[
  _DemoEntry('原子', 'Button', '按钮 — primary / cta / gold / secondary / text',
      _buildButton),
  _DemoEntry(
      '原子', 'Tag', '标签 — filled / outlined / light / plain × 5 色', _buildTag),
  _DemoEntry('原子', 'Price', '价格三段式 — 到手价 + 原价 + 前缀', _buildPrice),
  _DemoEntry('原子', 'Avatar & Badge', '头像 + 徽标 + 小红点', _buildAvatarBadge),

  _DemoEntry('交互', 'SearchBar', '胶囊形搜索栏', _buildSearchBar),
  _DemoEntry('交互', 'Segment', '分段切换（自提 / 外送）', _buildSegment),
  _DemoEntry('交互', 'Stepper', '加购步进器', _buildStepper),
  _DemoEntry('交互', 'Tabs', '下划线式分页切换', _buildTabs),
  _DemoEntry('交互', 'Tabbar', '底部导航栏', _buildTabbar),

  _DemoEntry('容器', 'Card', '白底圆角卡片容器', _buildCard),
  _DemoEntry('容器', 'Grid', '宫格导航（3/4/5 列）', _buildGrid),
  _DemoEntry('容器', 'Swiper', '轮播图 · 胶囊指示器', _buildSwiper),
  _DemoEntry('容器', 'NoticeBar', '通知 / 问候栏', _buildNoticeBar),
  _DemoEntry('容器', 'LocationBar', '门店定位栏', _buildLocationBar),
  _DemoEntry('容器', 'FloatingButton', '浮动球（AI / 购物车）', _buildFloatingButton),
  _DemoEntry('容器', 'CategorySidebar', '左侧品类导航', _buildCategorySidebar),

  _DemoEntry('业务', 'ProductCard', '商品卡片（菜单页列表项）', _buildProductCard),
  _DemoEntry('业务', 'CouponScroll', '横滑优惠券栏', _buildCoupon),
  _DemoEntry('业务', 'PromoCard', '促销卡（horizontal / vertical / banner）',
      _buildPromoCard),
  _DemoEntry('业务', 'LevelCard', '等级卡 + 进度 + 小蓝豆', _buildLevelCard),
  _DemoEntry('业务', 'MembershipPlan', '会员方案选择器 + 订阅 CTA',
      _buildMembershipPlan),
];

Widget _buildButton(BuildContext _) => const ButtonDemo();
Widget _buildTag(BuildContext _) => const TagDemo();
Widget _buildPrice(BuildContext _) => const PriceDemo();
Widget _buildAvatarBadge(BuildContext _) => const AvatarBadgeDemo();
Widget _buildSearchBar(BuildContext _) => const SearchBarDemo();
Widget _buildSegment(BuildContext _) => const SegmentDemo();
Widget _buildStepper(BuildContext _) => const StepperDemo();
Widget _buildTabs(BuildContext _) => const TabsDemo();
Widget _buildTabbar(BuildContext _) => const TabbarDemo();
Widget _buildCard(BuildContext _) => const CardDemo();
Widget _buildGrid(BuildContext _) => const GridDemo();
Widget _buildSwiper(BuildContext _) => const SwiperDemo();
Widget _buildNoticeBar(BuildContext _) => const NoticeBarDemo();
Widget _buildLocationBar(BuildContext _) => const LocationBarDemo();
Widget _buildFloatingButton(BuildContext _) => const FloatingButtonDemo();
Widget _buildCategorySidebar(BuildContext _) => const CategorySidebarDemo();
Widget _buildProductCard(BuildContext _) => const ProductCardDemo();
Widget _buildCoupon(BuildContext _) => const CouponDemo();
Widget _buildPromoCard(BuildContext _) => const PromoCardDemo();
Widget _buildLevelCard(BuildContext _) => const LevelCardDemo();
Widget _buildMembershipPlan(BuildContext _) => const MembershipPlanDemo();

class _IndexPage extends StatelessWidget {
  const _IndexPage();

  @override
  Widget build(BuildContext context) {
    final grouped = <String, List<_DemoEntry>>{};
    for (final d in _demos) {
      grouped.putIfAbsent(d.category, () => []).add(d);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('LKCN UI',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        backgroundColor: LkcnColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text('☕ 瑞幸风格 Flutter 组件库  ·  22 个组件',
                style: TextStyle(
                  fontSize: 13,
                  color: LkcnColors.textSecondary,
                )),
          ),
          for (final category in grouped.keys) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(category,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: LkcnTypo.bold,
                    color: LkcnColors.textTertiary,
                    letterSpacing: 1.2,
                  )),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(LkcnRadius.md),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (final d in grouped[category]!)
                    _Row(entry: d),
                ],
              ),
            ),
          ],
          const SizedBox(height: 32),
          const Center(
            child: Text('v0.1.0',
                style:
                    TextStyle(fontSize: 11, color: LkcnColors.textTertiary)),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.entry});
  final _DemoEntry entry;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: entry.builder),
      ),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: LkcnColors.borderLight, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: LkcnTypo.bold,
                        color: LkcnColors.textPrimary,
                      )),
                  const SizedBox(height: 2),
                  Text(entry.desc,
                      style: const TextStyle(
                        fontSize: 12,
                        color: LkcnColors.textSecondary,
                      )),
                ],
              ),
            ),
            const Icon(Icons.chevron_right,
                size: 18, color: LkcnColors.textTertiary),
          ],
        ),
      ),
    );
  }
}
