import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';

class TabbarDemo extends StatefulWidget {
  const TabbarDemo({super.key});
  @override
  State<TabbarDemo> createState() => _TabbarDemoState();
}

class _TabbarDemoState extends State<TabbarDemo> {
  int _active = 0;

  @override
  Widget build(BuildContext context) {
    final labels = ['首页', '菜单', '即享', '会员卡', '我的'];
    return Scaffold(
      backgroundColor: LkcnColors.pageBg,
      appBar: AppBar(
        title: const Text('Tabbar',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        backgroundColor: LkcnColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Text('当前：${labels[_active]}',
            style: const TextStyle(
                fontSize: 18, color: LkcnColors.textSecondary)),
      ),
      bottomNavigationBar: LkcnTabbar(
        active: _active,
        onChange: (i) => setState(() => _active = i),
        items: const [
          LkcnTabbarItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              text: '首页'),
          LkcnTabbarItem(
              icon: Icons.shopping_bag_outlined,
              activeIcon: Icons.shopping_bag,
              text: '菜单'),
          LkcnTabbarItem(
              icon: Icons.local_mall_outlined,
              activeIcon: Icons.local_mall,
              text: '即享'),
          LkcnTabbarItem(
              icon: Icons.workspace_premium_outlined,
              activeIcon: Icons.workspace_premium,
              text: '会员卡'),
          LkcnTabbarItem(
              icon: Icons.pets_outlined,
              activeIcon: Icons.pets,
              text: '我的',
              badge: 11),
        ],
      ),
    );
  }
}
