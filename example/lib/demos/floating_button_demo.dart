import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';

class FloatingButtonDemo extends StatelessWidget {
  const FloatingButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LkcnColors.pageBg,
      appBar: AppBar(
        title: const Text('FloatingButton',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        backgroundColor: LkcnColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              Text(
                '浮动球通常放在 Stack 顶层或 Scaffold 的 floatingActionButton 位置。'
                '瑞幸菜单页用它放「AI Lucky」吉祥物 + 购物车。',
                style: TextStyle(fontSize: 13, color: LkcnColors.textSecondary),
              ),
              SizedBox(height: 200),
              Text('↘ 看右下角 + 左下角',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: LkcnColors.textTertiary)),
            ],
          ),
          Positioned(
            right: 20,
            bottom: 32,
            child: LkcnFloatingButton(
              icon: const Icon(Icons.shopping_cart),
              badge: 3,
              onTap: () {},
            ),
          ),
          Positioned(
            left: 20,
            bottom: 32,
            child: LkcnFloatingButton(
              text: 'AI',
              color: LkcnColors.coffeeBrown,
              size: 48,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
