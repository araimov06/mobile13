import 'package:material_ui/material_ui.dart';

import '../widgets/ring_painter.dart';

class RingDemo extends StatefulWidget {
  const RingDemo({super.key});

  @override
  State<RingDemo> createState() => _RingDemoState();
}

class _RingDemoState extends State<RingDemo> {
  double _target = 0.75;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress ring')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: _target),
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => SizedBox(
                width: 200,
                height: 200,
                child: CustomPaint(
                  painter: RingPainter(value),
                  child: Center(
                    child: Text(
                      '${(value * 100).round()} %',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: () =>
                  setState(() => _target = _target == 0 ? 0.75 : 0),
              child: const Text('Replay'),
            ),
          ],
        ),
      ),
    );
  }
}
