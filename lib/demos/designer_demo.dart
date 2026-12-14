import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:lottie/lottie.dart' show Lottie;
import 'package:rive/rive.dart'
    show Artboard, RiveAnimation, SMIBool, StateMachineController;

const _lottieAsset = 'assets/lottie/heart.json';
const _riveAsset = 'assets/rive/demo.riv';
const _riveMachine = 'State Machine 1';
const _riveInput = 'active';

class DesignerDemo extends StatefulWidget {
  const DesignerDemo({super.key});

  @override
  State<DesignerDemo> createState() => _DesignerDemoState();
}

class _DesignerDemoState extends State<DesignerDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _lottie = AnimationController(vsync: this);
  late final Future<bool> _riveAvailable = _exists(_riveAsset);

  bool _liked = false;
  SMIBool? _input;

  @override
  void dispose() {
    _lottie.dispose();
    super.dispose();
  }

  Future<bool> _exists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _toggleLike() {
    if (_lottie.duration == null) return;
    if (_liked) {
      _lottie.reverse();
    } else {
      _lottie.forward();
    }
    setState(() => _liked = !_liked);
  }

  void _playAgain() {
    if (_lottie.duration == null) return;
    _lottie.forward(from: 0);
    setState(() => _liked = true);
  }

  void _onRiveInit(Artboard artboard) {
    final controller =
        StateMachineController.fromArtboard(artboard, _riveMachine);
    if (controller == null) return;
    artboard.addController(controller);
    _input = controller.findInput<bool>(_riveInput) as SMIBool?;
  }

  void _toggleRive() {
    final input = _input;
    if (input != null) input.value = !input.value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie and Rive')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Lottie: tap the heart to play it forward, tap again to reverse'),
          GestureDetector(
            onTap: _toggleLike,
            child: Lottie.asset(
              _lottieAsset,
              controller: _lottie,
              height: 200,
              onLoaded: (composition) => _lottie.duration = composition.duration,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 200,
                child: Center(child: Text('Add $_lottieAsset')),
              ),
            ),
          ),
          FilledButton(
            onPressed: _playAgain,
            child: const Text('Play again'),
          ),
          const SizedBox(height: 24),
          const Text('Rive: a .riv file with its own state machine'),
          FutureBuilder<bool>(
            future: _riveAvailable,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const SizedBox(height: 240);
              }
              if (snapshot.data != true) {
                return const SizedBox(
                  height: 240,
                  child: Center(child: Text('Add $_riveAsset')),
                );
              }
              return SizedBox(
                height: 240,
                child: RiveAnimation.asset(
                  _riveAsset,
                  fit: BoxFit.contain,
                  onInit: _onRiveInit,
                ),
              );
            },
          ),
          FilledButton(
            onPressed: _toggleRive,
            child: const Text('Toggle Rive input'),
          ),
        ],
      ),
    );
  }
}
