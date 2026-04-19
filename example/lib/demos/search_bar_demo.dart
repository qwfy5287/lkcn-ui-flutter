import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class SearchBarDemo extends StatefulWidget {
  const SearchBarDemo({super.key});
  @override
  State<SearchBarDemo> createState() => _SearchBarDemoState();
}

class _SearchBarDemoState extends State<SearchBarDemo> {
  String _value = '';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'SearchBar',
      children: [
        DemoSection(
          title: '基础',
          desc: '聚焦时显示取消按钮',
          child: LkcnSearchBar(
            placeholder: '请输入商品名',
            onChanged: (v) => setState(() => _value = v),
            onSubmitted: (v) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('搜索：$v')),
            ),
          ),
        ),
        DemoSection(
          title: '无清除按钮',
          child: const LkcnSearchBar(
            placeholder: '搜索订单',
            showClear: false,
            showAction: false,
          ),
        ),
        DemoSection(
          title: '当前输入',
          child: Text(_value.isEmpty ? '（未输入）' : _value,
              style: const TextStyle(
                fontSize: 13,
                color: LkcnColors.textSecondary,
              )),
        ),
      ],
    );
  }
}
