import 'package:material_ui/material_ui.dart';

import '../widgets/wave_painter.dart';
import 'dots_demo.dart';
import 'ring_demo.dart';

class CustomDemo extends StatefulWidget {
  const CustomDemo({super.key});

  @override
  State<CustomDemo> createState() => _CustomDemoState();
}

class _CustomDemoState extends State<CustomDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Custom animation')),
        body: CustomPaint(
          painter: WavePainter(_controller, Colors.teal),
          child: SizedBox.expand(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 8,
                  children: [
                    FilledButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const RingDemo()),
                      ),
                      child: const Text('Progress ring'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const DotsDemo()),
                      ),
                      child: const Text('Loading dots'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
