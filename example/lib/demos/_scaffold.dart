import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';

/// demo 页面统一脚手架：顶部标题栏 + 分组 Section。
class DemoScaffold extends StatelessWidget {
  const DemoScaffold({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LkcnColors.pageBg,
      appBar: AppBar(
        title: Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700)),
        backgroundColor: LkcnColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: children,
      ),
    );
  }
}

class DemoSection extends StatelessWidget {
  const DemoSection({
    super.key,
    required this.title,
    required this.child,
    this.desc,
  });
  final String title;
  final String? desc;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: LkcnTypo.bold,
                      color: LkcnColors.textPrimary,
                    )),
                if (desc != null) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(desc!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: LkcnColors.textTertiary,
                        )),
                  ),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(LkcnRadius.md),
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}
