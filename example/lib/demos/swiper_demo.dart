import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class SwiperDemo extends StatefulWidget {
  const SwiperDemo({super.key});
  @override
  State<SwiperDemo> createState() => _SwiperDemoState();
}

class _SwiperDemoState extends State<SwiperDemo> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Swiper',
      children: [
        DemoSection(
          title: '自动播放 · 胶囊指示器',
          desc: '激活点拉长',
          child: SizedBox(
            height: 160,
            child: _FakeSwiper(
              onChange: (i) => setState(() => _current = i),
            ),
          ),
        ),
        DemoSection(
          title: '当前索引',
          child: Text('current = $_current',
              style: const TextStyle(
                  fontSize: 12, color: LkcnColors.textSecondary)),
        ),
        DemoSection(
          title: '使用说明',
          child: const Text(
            '生产环境请使用 LkcnSwiper，传入真实图片 URL 或 asset 路径。'
            '这里没有图片资源，用渐变 Container 模拟轮播面板。',
            style:
                TextStyle(fontSize: 12, color: LkcnColors.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _FakeSwiper extends StatefulWidget {
  const _FakeSwiper({required this.onChange});
  final ValueChanged<int> onChange;

  @override
  State<_FakeSwiper> createState() => _FakeSwiperState();
}

class _FakeSwiperState extends State<_FakeSwiper> {
  int _i = 0;
  final _panels = const [
    ('埃塞金烘系列', '上新 · 爆款预定', Color(0xFF2A1810)),
    ('茉莉美式咖啡液', '新品 · 买一送一', Color(0xFF2B7D5B)),
    ('瑞王卡 连续包月', '月省 50+', Color(0xFF002FA7)),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(LkcnRadius.md),
      child: Stack(
        children: [
          PageView.builder(
            itemCount: _panels.length,
            onPageChanged: (i) {
              setState(() => _i = i);
              widget.onChange(i);
            },
            itemBuilder: (_, i) {
              final p = _panels[i];
              return Container(
                color: p.$3,
                padding: const EdgeInsets.all(18),
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(p.$1,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: LkcnTypo.bold)),
                    const SizedBox(height: 4),
                    Text(p.$2,
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12)),
                  ],
                ),
              );
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _panels.length,
                (idx) => AnimatedContainer(
                  duration: LkcnMotion.fast,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: idx == _i ? 14 : 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: idx == _i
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
    );
  }
}
