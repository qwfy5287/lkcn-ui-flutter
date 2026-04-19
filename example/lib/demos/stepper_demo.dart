import 'package:flutter/material.dart';
import 'package:lkcn_ui/lkcn_ui.dart';
import '_scaffold.dart';

class StepperDemo extends StatefulWidget {
  const StepperDemo({super.key});
  @override
  State<StepperDemo> createState() => _StepperDemoState();
}

class _StepperDemoState extends State<StepperDemo> {
  int _a = 0;
  int _b = 3;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Stepper',
      children: [
        DemoSection(
          title: '折叠态（value = 0）',
          desc: '瑞幸特色：初始只显示蓝色圆形 +',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('生椰拿铁',
                  style: TextStyle(
                      fontSize: 14, fontWeight: LkcnTypo.medium)),
              LkcnStepper(
                value: _a,
                onChanged: (v) => setState(() => _a = v),
              ),
            ],
          ),
        ),
        DemoSection(
          title: '展开态（value > 0）',
          desc: '显示减号 / 数字 / 加号',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('冰吸生椰拿铁',
                  style: TextStyle(
                      fontSize: 14, fontWeight: LkcnTypo.medium)),
              LkcnStepper(
                value: _b,
                min: 0,
                max: 10,
                onChanged: (v) => setState(() => _b = v),
                onAdd: () {},
                onMinus: () {},
              ),
            ],
          ),
        ),
        DemoSection(
          title: '当前数量',
          child: Text('杯数 · $_a + $_b = ${_a + _b}',
              style: const TextStyle(
                  fontSize: 12, color: LkcnColors.textSecondary)),
        ),
      ],
    );
  }
}
