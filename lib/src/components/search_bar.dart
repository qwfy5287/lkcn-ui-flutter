import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnSearchBar — 对应 lkcn-search-bar 小程序组件
///
/// 胶囊形圆角输入框 + 左侧搜索图标 + 右侧清除 / 取消按钮。
class LkcnSearchBar extends StatefulWidget {
  const LkcnSearchBar({
    super.key,
    this.value = '',
    this.placeholder = '搜索',
    this.autoFocus = false,
    this.showIcon = true,
    this.showClear = true,
    this.showAction = true,
    this.actionText = '取消',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.onCancel,
    this.onFocus,
    this.onBlur,
  });

  final String value;
  final String placeholder;
  final bool autoFocus;
  final bool showIcon;
  final bool showClear;
  final bool showAction;
  final String actionText;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final VoidCallback? onCancel;
  final VoidCallback? onFocus;
  final VoidCallback? onBlur;

  @override
  State<LkcnSearchBar> createState() => _LkcnSearchBarState();
}

class _LkcnSearchBarState extends State<LkcnSearchBar> {
  late final TextEditingController _ctrl;
  late final FocusNode _focusNode;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() => _focused = _focusNode.hasFocus);
      _focused ? widget.onFocus?.call() : widget.onBlur?.call();
    });
  }

  @override
  void didUpdateWidget(covariant LkcnSearchBar old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value && widget.value != _ctrl.text) {
      _ctrl.text = widget.value;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _clear() {
    _ctrl.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: LkcnColors.pageBg,
              borderRadius: BorderRadius.circular(LkcnRadius.pill),
            ),
            child: Row(
              children: [
                if (widget.showIcon) ...[
                  const Icon(Icons.search, size: 16, color: LkcnColors.textSecondary),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    focusNode: _focusNode,
                    autofocus: widget.autoFocus,
                    textInputAction: TextInputAction.search,
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    style: const TextStyle(
                      fontSize: 13,
                      color: LkcnColors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      hintText: widget.placeholder,
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: LkcnColors.textPlaceholder,
                      ),
                    ),
                  ),
                ),
                if (widget.showClear && _ctrl.text.isNotEmpty)
                  GestureDetector(
                    onTap: _clear,
                    child: const Icon(Icons.cancel,
                        size: 16, color: LkcnColors.textTertiary),
                  ),
              ],
            ),
          ),
        ),
        if (widget.showAction && _focused) ...[
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              _focusNode.unfocus();
              widget.onCancel?.call();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Text(
                widget.actionText,
                style: const TextStyle(
                  color: LkcnColors.primary,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
