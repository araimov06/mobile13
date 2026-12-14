import 'package:material_ui/material_ui.dart';
import 'package:flutter/physics.dart';

class PhysicsDemo extends StatefulWidget {
  const PhysicsDemo({super.key});

  @override
  State<PhysicsDemo> createState() => _PhysicsDemoState();
}

class _PhysicsDemoState extends State<PhysicsDemo>
    with TickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController.unbounded(vsync: this);
  late final AnimationController _fall = AnimationController(vsync: this);
  late final AnimationController _bounce =
      AnimationController.unbounded(vsync: this);

  Alignment _dragAlignment = Alignment.center;
  Animation<Alignment> _animation =
      const AlwaysStoppedAnimation(Alignment.center);

  @override
  void initState() {
    super.initState();
    _controller.addListener(
      () => setState(() => _dragAlignment = _animation.value),
    );
    _fall.addStatusListener((status) {
      if (status == AnimationStatus.completed) _bounceBall();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _fall.dispose();
    _bounce.dispose();
    super.dispose();
  }

  void _runSpring(Offset pixelsPerSecond, Size size) {
    _animation = _controller
        .drive(AlignmentTween(begin: _dragAlignment, end: Alignment.center));
    final velocity = Offset(
      pixelsPerSecond.dx / size.width,
      pixelsPerSecond.dy / size.height,
    ).distance;
    const spring = SpringDescription(mass: 1, stiffness: 180, damping: 12);
    _controller.animateWith(SpringSimulation(spring, 0, 1, -velocity));
  }

  void _drop() {
    _bounce.stop();
    _bounce.value = 0;
    _fall.value = 0;
    _fall.animateWith(GravitySimulation(2.0, 0, 1, 0));
  }

  void _bounceBall() {
    const spring = SpringDescription(mass: 1, stiffness: 300, damping: 8);
    _bounce.animateWith(SpringSimulation(spring, 0, 0, -3));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Physics: spring and gravity')),
      body: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.biggest;
                return GestureDetector(
                  onPanDown: (_) => _controller.stop(),
                  onPanUpdate: (details) => setState(() {
                    _dragAlignment += Alignment(
                      details.delta.dx / (size.width / 2),
                      details.delta.dy / (size.height / 2),
                    );
                  }),
                  onPanEnd: (details) =>
                      _runSpring(details.velocity.pixelsPerSecond, size),
                  child: Align(
                    alignment: _dragAlignment,
                    child: const Card(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: FlutterLogo(size: 96),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            height: 200,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 3),
              ),
            ),
            child: AnimatedBuilder(
              animation: Listenable.merge([_fall, _bounce]),
              builder: (context, _) {
                final y = (_fall.value + _bounce.value).clamp(0.0, 1.0).toDouble();
                return Align(
                  alignment: Alignment(0, -1 + 2 * y),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: FilledButton(onPressed: _drop, child: const Text('Drop')),
          ),
        ],
      ),
    );
  }
}
