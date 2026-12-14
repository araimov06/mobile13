import 'package:animations/animations.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingDemo extends StatefulWidget {
  const OnboardingDemo({super.key});

  @override
  State<OnboardingDemo> createState() => _OnboardingDemoState();
}

class _OnboardingDemoState extends State<OnboardingDemo> {
  static const _steps = [
    (Icons.waving_hand, 'Welcome', 'Step 1 sits to the left of step 2.'),
    (Icons.swipe, 'Move along', 'Next slides the page along the x axis.'),
    (Icons.flag, 'Done', 'Back slides the same way in reverse.'),
  ];

  int _step = 0;
  bool _reverse = false;

  void _go(int delta) => setState(() {
        _reverse = delta < 0;
        _step += delta;
      });

  void _openDialog() {
    showModal<void>(
      context: context,
      configuration: const FadeScaleTransitionConfiguration(),
      builder: (context) => AlertDialog(
        title: const Text('Fade and scale'),
        content: const Text('This dialog uses showModal from the animations package.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final last = _steps.length - 1;
    return Scaffold(
      appBar: AppBar(title: const Text('Shared axis and fade scale')),
      body: Column(
        children: [
          Expanded(
            child: PageTransitionSwitcher(
              reverse: _reverse,
              transitionBuilder: (child, primary, secondary) =>
                  SharedAxisTransition(
                animation: primary,
                secondaryAnimation: secondary,
                transitionType: SharedAxisTransitionType.horizontal,
                child: child,
              ),
              child: _StepPage(
                key: ValueKey(_step),
                icon: _steps[_step].$1,
                title: _steps[_step].$2,
                text: _steps[_step].$3,
              ),
            ),
          ),
          OutlinedButton(onPressed: _openDialog, child: const Text('Open dialog')),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                TextButton(
                  onPressed: _step == 0 ? null : () => _go(-1),
                  child: const Text('Back'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: _step == last
                      ? () => Navigator.of(context).pop()
                      : () => _go(1),
                  child: Text(_step == last ? 'Finish' : 'Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepPage extends StatelessWidget {
  const _StepPage({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 96, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(text),
          ],
        ),
      );
}
