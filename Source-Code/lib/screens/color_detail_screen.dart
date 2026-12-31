import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/color_catalog.dart';
import '../models/color_entry.dart';
import '../services/collection_store.dart';

class ColorDetailScreen extends StatelessWidget {
  const ColorDetailScreen({
    super.key,
    required this.entry,
    required this.store,
  });

  final ColorEntry entry;
  final CollectionStore store;

  @override
  Widget build(BuildContext context) {
    final related = colorCatalog
        .where(
          (candidate) =>
              candidate.id != entry.id && candidate.family == entry.family,
        )
        .take(4)
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(entry.name),
        actions: [
          AnimatedBuilder(
            animation: store,
            builder: (context, _) => IconButton(
              tooltip: store.isColorSaved(entry.id)
                  ? 'Remove from saved colors'
                  : 'Save color',
              onPressed: () => _toggleFavorite(context),
              icon: Icon(
                store.isColorSaved(entry.id)
                    ? Icons.favorite
                    : Icons.favorite_border,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              children: [
                Container(
                  height: 170,
                  decoration: BoxDecoration(
                    color: entry.color,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    entry.hex,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: _textColor(entry.color),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  entry.family,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 20),
                _EntrySection(
                  title: 'Origin',
                  icon: Icons.public,
                  content: entry.origin,
                ),
                _EntrySection(
                  title: 'History',
                  icon: Icons.history,
                  content: entry.history,
                ),
                _EntrySection(
                  title: 'Meaning',
                  icon: Icons.lightbulb_outline,
                  content: entry.meaning,
                ),
                _EntrySection(
                  title: 'Artistic uses',
                  icon: Icons.brush_outlined,
                  content: entry.artisticUses,
                ),
                _EntrySection(
                  title: 'Interesting fact',
                  icon: Icons.auto_awesome_outlined,
                  content: entry.fact,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: entry.hex));
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${entry.hex} copied')),
                    );
                  },
                  icon: const Icon(Icons.copy),
                  label: const Text('Copy HEX value'),
                ),
                if (related.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Related shades',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final shade in related)
                        ActionChip(
                          avatar: CircleAvatar(backgroundColor: shade.color),
                          label: Text(shade.name),
                          onPressed: () => Navigator.of(context)
                              .pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) => ColorDetailScreen(
                                    entry: shade,
                                    store: store,
                                  ),
                                ),
                              ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 20),
                Text(
                  'Color meanings are contextual and may differ across communities and historical periods.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _toggleFavorite(BuildContext context) async {
    try {
      await store.toggleColor(entry.id);
    } on StateError catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  Color _textColor(Color color) {
    return ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : Colors.black;
  }
}

class _EntrySection extends StatelessWidget {
  const _EntrySection({
    required this.title,
    required this.icon,
    required this.content,
  });

  final String title;
  final IconData icon;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(content, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
