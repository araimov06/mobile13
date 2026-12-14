import 'package:material_ui/material_ui.dart';

const _gridTitle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontWeight: FontWeight.bold,
);

const _detailTitle = TextStyle(
  color: Colors.black87,
  fontSize: 28,
  fontWeight: FontWeight.bold,
);

class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});

  static const colors = [Colors.red, Colors.green, Colors.blue, Colors.amber];
  static const labels = ['Red', 'Green', 'Blue', 'Amber'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared element (Hero)')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          for (final (i, color) in colors.indexed)
            GestureDetector(
              key: ValueKey('tile-$i'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => HeroDetail(
                    index: i,
                    label: labels[i],
                    color: color,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Hero(
                      tag: 'box-$i',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: ColoredBox(color: color),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Hero(
                      tag: 'title-$i',
                      child: Material(
                        color: Colors.transparent,
                        child: Text(labels[i], style: _gridTitle),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class HeroDetail extends StatelessWidget {
  const HeroDetail({
    super.key,
    required this.index,
    required this.label,
    required this.color,
  });

  final int index;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('box-$index')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'box-$index',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: 300,
                  width: double.infinity,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Hero(
              tag: 'title-$index',
              child: Material(
                color: Colors.transparent,
                child: Text(label, style: _detailTitle),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Same tag on two routes: Flutter flies the widget between them.',
            ),
          ],
        ),
      ),
    );
  }
}
