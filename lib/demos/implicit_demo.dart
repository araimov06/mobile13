import 'package:material_ui/material_ui.dart';

class ImplicitDemo extends StatefulWidget {
  const ImplicitDemo({super.key});

  @override
  State<ImplicitDemo> createState() => _ImplicitDemoState();
}

class _ImplicitDemoState extends State<ImplicitDemo> {
  bool _big = false;
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Implicit animations')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: AnimatedContainer(
              key: const Key('box'),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              width: _big ? 220 : 100,
              height: _big ? 220 : 100,
              decoration: BoxDecoration(
                color: _big ? Colors.teal : Colors.orange,
                borderRadius: BorderRadius.circular(_big ? 48 : 8),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: AnimatedOpacity(
              opacity: _big ? 1.0 : 0.2,
              duration: const Duration(milliseconds: 400),
              child: const Text('Hello, motion!'),
            ),
          ),
          const SizedBox(height: 16),
          AnimatedPadding(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            padding: EdgeInsets.all(_big ? 32 : 8),
            child: Container(height: 40, color: Colors.teal.shade100),
          ),
          SizedBox(
            height: 60,
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutBack,
              alignment: _big ? Alignment.centerRight : Alignment.centerLeft,
              child: const FlutterLogo(size: 48),
            ),
          ),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 500),
            style: TextStyle(
              fontSize: _big ? 32 : 16,
              fontWeight: _big ? FontWeight.bold : FontWeight.normal,
              color: _big ? Colors.teal : Colors.grey,
            ),
            child: const Text('Text style changes'),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                ),
                child: Text(
                  '$_count',
                  key: ValueKey(_count),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 16),
              FilledButton(
                onPressed: () => setState(() => _count++),
                child: const Text('+1'),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _big = !_big),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
