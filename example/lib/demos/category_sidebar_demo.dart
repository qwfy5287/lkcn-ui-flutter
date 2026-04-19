import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';

class CategorySidebarDemo extends StatefulWidget {
  const CategorySidebarDemo({super.key});
  @override
  State<CategorySidebarDemo> createState() => _CategorySidebarDemoState();
}

class _CategorySidebarDemoState extends State<CategorySidebarDemo> {
  int _active = 1;

  static const _cats = [
    LkcnCategoryItem(text: '爆款推荐'),
    LkcnCategoryItem(text: '生椰家族', tag: '新品'),
    LkcnCategoryItem(text: '拿铁'),
    LkcnCategoryItem(text: '美式'),
    LkcnCategoryItem(text: '小鹿茶', dot: true),
    LkcnCategoryItem(text: '轻乳茶'),
    LkcnCategoryItem(text: '冰萃咖啡'),
    LkcnCategoryItem(text: '小食饮品'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LkcnColors.pageBg,
      appBar: AppBar(
        title: const Text('CategorySidebar',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        backgroundColor: LkcnColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Row(
        children: [
          LkcnCategorySidebar(
            categories: _cats,
            active: _active,
            onChange: (i) => setState(() => _active = i),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _cats[_active].text,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: LkcnTypo.bold,
                      color: LkcnColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '<右侧商品列表>',
                    style: TextStyle(color: LkcnColors.textTertiary),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
