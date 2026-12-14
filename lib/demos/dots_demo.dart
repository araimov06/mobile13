import 'package:material_ui/material_ui.dart';

import '../widgets/dots_painter.dart';

class DotsDemo extends StatefulWidget {
  const DotsDemo({super.key});

  @override
  State<DotsDemo> createState() => _DotsDemoState();
}

class _DotsDemoState extends State<DotsDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 1))
        ..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Loading dots')),
        body: Center(
          child: CustomPaint(
            size: const Size(200, 60),
            painter: DotsPainter(_controller, Colors.teal),
          ),
        ),
      );
}
