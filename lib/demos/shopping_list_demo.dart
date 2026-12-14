import 'package:material_ui/material_ui.dart';

class _Item {
  const _Item(this.name, this.note);

  final String name;
  final String note;
}

class ShoppingListDemo extends StatefulWidget {
  const ShoppingListDemo({super.key});

  @override
  State<ShoppingListDemo> createState() => _ShoppingListDemoState();
}

class _ShoppingListDemoState extends State<ShoppingListDemo> {
  static const _duration = Duration(milliseconds: 300);

  final _listKey = GlobalKey<AnimatedListState>();
  final _gridKey = GlobalKey<AnimatedGridState>();
  final _field = TextEditingController();
  final _items = <_Item>[
    const _Item('Milk', '2 litres'),
    const _Item('Bread', 'whole wheat'),
    const _Item('Rice', '1 kg'),
  ];

  bool _grid = false;
  bool _clearing = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  void _add() {
    final text = _field.text.trim();
    if (text.isEmpty) return;
    final parts = text.split(',');
    final item = _Item(
      parts.first.trim(),
      parts.length > 1 ? parts.sublist(1).join(',').trim() : '',
    );
    _field.clear();
    setState(() => _items.insert(0, item));
    if (_grid) {
      _gridKey.currentState?.insertItem(0, duration: _duration);
    } else {
      _listKey.currentState?.insertItem(0, duration: _duration);
    }
  }

  void _removeAt(int index) {
    if (index < 0 || index >= _items.length) return;
    final item = _items[index];
    setState(() => _items.removeAt(index));
    if (_grid) {
      _gridKey.currentState?.removeItem(
        index,
        (context, animation) => _removedTile(item, animation),
        duration: _duration,
      );
    } else {
      _listKey.currentState?.removeItem(
        index,
        (context, animation) => _removedTile(item, animation),
        duration: _duration,
      );
    }
  }

  Future<void> _clearAll() async {
    if (_clearing) return;
    _clearing = true;
    while (_items.isNotEmpty && mounted) {
      _removeAt(0);
      await Future<void>.delayed(const Duration(milliseconds: 80));
    }
    _clearing = false;
  }

  Widget _addedTile(_Item item, Animation<double> animation) {
    final position = animation.drive(
      Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOut)),
    );
    return SlideTransition(
      position: position,
      child: Card(
        child: ListTile(
          title: Text(item.name),
          subtitle: item.note.isEmpty ? null : Text(item.note),
          trailing: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => _removeAt(_items.indexOf(item)),
          ),
        ),
      ),
    );
  }

  Widget _removedTile(_Item item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: Card(
          child: ListTile(
            title: Text(item.name),
            subtitle: const Text('removing…'),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = _items.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping list'),
        actions: [
          IconButton(
            tooltip: _grid ? 'List view' : 'Grid view',
            icon: Icon(_grid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _grid = !_grid),
          ),
          TextButton(
            onPressed: _items.isEmpty ? null : _clearAll,
            child: const Text('Clear all'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _field,
                    decoration: const InputDecoration(
                      hintText: 'Add an item… (name, detail)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _add(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _add, child: const Text('Add')),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                if (_grid)
                  AnimatedGrid(
                    key: _gridKey,
                    initialItemCount: _items.length,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2.2,
                    ),
                    itemBuilder: (context, index, animation) =>
                        _addedTile(_items[index], animation),
                  )
                else
                  AnimatedList(
                    key: _listKey,
                    initialItemCount: _items.length,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemBuilder: (context, index, animation) =>
                        _addedTile(_items[index], animation),
                  ),
                if (_items.isEmpty)
                  const IgnorePointer(
                    child: Center(
                      child: Text('Nothing to buy yet. Add your first item above.'),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('$count ${count == 1 ? 'item' : 'items'}'),
            ),
          ),
        ],
      ),
    );
  }
}
