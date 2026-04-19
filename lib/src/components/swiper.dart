import 'package:flutter/material.dart';
import '../tokens.dart';

class LkcnSwiperItem {
  const LkcnSwiperItem({
    required this.image,
    this.title,
    this.subtitle,
    this.onTap,
  });
  final String image;
  final String? title;
  final String? subtitle;
  final VoidCallback? onTap;
}

/// LkcnSwiper — 对应 lkcn-swiper 小程序组件
///
/// 自动轮播图，指示器为瑞幸风格：激活点拉长为胶囊。支持标题叠加层。
class LkcnSwiper extends StatefulWidget {
  const LkcnSwiper({
    super.key,
    required this.items,
    this.height = 180,
    this.autoplay = true,
    this.interval = const Duration(milliseconds: 4000),
    this.showDots = true,
    this.fit = BoxFit.cover,
    this.radius = LkcnRadius.md,
    this.onChange,
  });

  final List<LkcnSwiperItem> items;
  final double height;
  final bool autoplay;
  final Duration interval;
  final bool showDots;
  final BoxFit fit;
  final double radius;
  final ValueChanged<int>? onChange;

  @override
  State<LkcnSwiper> createState() => _LkcnSwiperState();
}

class _LkcnSwiperState extends State<LkcnSwiper> {
  final PageController _pc = PageController();
  int _current = 0;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    if (widget.autoplay && widget.items.length > 1) _scheduleNext();
  }

  void _scheduleNext() {
    Future.delayed(widget.interval, () {
      if (_disposed || !mounted) return;
      final next = (_current + 1) % widget.items.length;
      _pc.animateToPage(next,
          duration: LkcnMotion.normal, curve: LkcnMotion.ease);
      _scheduleNext();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          children: [
            PageView.builder(
              controller: _pc,
              itemCount: widget.items.length,
              onPageChanged: (i) {
                setState(() => _current = i);
                widget.onChange?.call(i);
              },
              itemBuilder: (_, i) {
                final item = widget.items[i];
                return GestureDetector(
                  onTap: item.onTap,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      item.image.startsWith('http')
                          ? Image.network(item.image, fit: widget.fit)
                          : Image.asset(item.image, fit: widget.fit),
                      if (item.title != null || item.subtitle != null)
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 24,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (item.title != null)
                                Text(
                                  item.title!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: LkcnTypo.bold,
                                  ),
                                ),
                              if (item.subtitle != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  item.subtitle!,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            if (widget.showDots && widget.items.length > 1)
              Positioned(
                left: 0,
                right: 0,
                bottom: 8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.items.length,
                    (i) => AnimatedContainer(
                      duration: LkcnMotion.fast,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _current ? 14 : 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: i == _current
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
