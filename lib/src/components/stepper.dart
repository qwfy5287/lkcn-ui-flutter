import 'package:flutter/material.dart';
import '../tokens.dart';

/// LkcnStepper — 对应 lkcn-stepper 小程序组件
///
/// 瑞幸特色交互：value=0 时只显示圆形 `+` 加购按钮；value>0 时展开
/// 为 `[-] n [+]` 三段式。
class LkcnStepper extends StatelessWidget {
  const LkcnStepper({
    super.key,
    this.value = 0,
    this.min = 0,
    this.max = 99,
    this.step = 1,
    this.onChanged,
    this.onAdd,
    this.onMinus,
  });

  final int value;
  final int min;
  final int max;
  final int step;
  final ValueChanged<int>? onChanged;
  final VoidCallback? onAdd;
  final VoidCallback? onMinus;

  void _add() {
    final next = (value + step).clamp(min, max);
    if (next != value) onChanged?.call(next);
    onAdd?.call();
  }

  void _minus() {
    final next = (value - step).clamp(min, max);
    if (next != value) onChanged?.call(next);
    onMinus?.call();
  }

  @override
  Widget build(BuildContext context) {
    if (value <= 0) {
      return GestureDetector(
        onTap: _add,
        child: Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: LkcnColors.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.add, color: Colors.white, size: 18),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _btn(Icons.remove, _minus, outlined: true),
        Container(
          width: 30,
          alignment: Alignment.center,
          child: Text(
            '$value',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: LkcnTypo.bold,
              color: LkcnColors.textPrimary,
            ),
          ),
        ),
        _btn(Icons.add, _add),
      ],
    );
  }

  Widget _btn(IconData icon, VoidCallback onTap, {bool outlined = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: outlined ? Colors.transparent : LkcnColors.primary,
          shape: BoxShape.circle,
          border: outlined ? Border.all(color: LkcnColors.primary, width: 1.5) : null,
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          color: outlined ? LkcnColors.primary : Colors.white,
          size: 16,
        ),
      ),
    );
  }
}
