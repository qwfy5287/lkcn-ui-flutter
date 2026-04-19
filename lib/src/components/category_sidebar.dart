import 'package:flutter/material.dart';
import '../tokens.dart';

class LkcnCategoryItem {
  const LkcnCategoryItem({
    required this.text,
    this.icon,
    this.tag,
    this.tagColor = LkcnColors.accentOrange,
    this.dot = false,
  });

  final String text;

  /// IconData / Widget / 图片 URL
  final Object? icon;

  /// 角标文字，如「新品」
  final String? tag;
  final Color tagColor;
  final bool dot;
}

/// LkcnCategorySidebar — 对应 lkcn-category-sidebar 小程序组件
///
/// 菜单页左侧竖版品类导航。选中态：白底 + 左侧蓝色竖条 + 蓝色加粗文字。
/// 未选中：灰底深色文字。
class LkcnCategorySidebar extends StatelessWidget {
  const LkcnCategorySidebar({
    super.key,
    required this.categories,
    this.active = 0,
    this.width = 84,
    this.onChange,
  });

  final List<LkcnCategoryItem> categories;
  final int active;
  final double width;
  final ValueChanged<int>? onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      color: LkcnColors.pageBg,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: categories.length,
        itemBuilder: (_, i) {
          final selected = i == active;
          final item = categories[i];
          return GestureDetector(
            onTap: () {
              if (!selected) onChange?.call(i);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              color: selected ? Colors.white : Colors.transparent,
              child: Row(
                children: [
                  if (selected)
                    Container(
                      width: 3,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: LkcnColors.primary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(2),
                          bottomRight: Radius.circular(2),
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 3),
                  Expanded(
                    child: Column(
                      children: [
                        if (item.icon != null) ...[
                          _icon(item.icon!),
                          const SizedBox(height: 4),
                        ],
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Text(
                              item.text,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight:
                                    selected ? LkcnTypo.bold : LkcnTypo.regular,
                                color: selected
                                    ? LkcnColors.primary
                                    : LkcnColors.textPrimary,
                              ),
                            ),
                            if (item.tag != null)
                              Positioned(
                                right: -24,
                                top: -8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: item.tagColor,
                                    borderRadius:
                                        BorderRadius.circular(LkcnRadius.xs),
                                  ),
                                  child: Text(
                                    item.tag!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      height: 1,
                                    ),
                                  ),
                                ),
                              ),
                            if (item.dot)
                              const Positioned(
                                right: -8,
                                top: -2,
                                child: _RedDot(),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _icon(Object data) {
    if (data is IconData) {
      return Icon(data, size: 22, color: LkcnColors.textSecondary);
    }
    if (data is Widget) return data;
    if (data is String) {
      return data.startsWith('http')
          ? Image.network(data, width: 28, height: 28)
          : Image.asset(data, width: 28, height: 28);
    }
    return const SizedBox(width: 28, height: 28);
  }
}

class _RedDot extends StatelessWidget {
  const _RedDot();
  @override
  Widget build(BuildContext context) => Container(
        width: 6,
        height: 6,
        decoration: const BoxDecoration(
          color: LkcnColors.accentRed,
          shape: BoxShape.circle,
        ),
      );
}
