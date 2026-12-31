import 'package:material_ui/material_ui.dart';

import '../data/color_catalog.dart';
import '../models/color_entry.dart';
import '../services/collection_store.dart';
import '../widgets/color_entry_card.dart';
import 'color_detail_screen.dart';
import 'voice_assistant_screen.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({super.key, required this.store});

  final CollectionStore store;

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  String _query = '';

  ColorEntry get _featured {
    final day = DateTime.now().difference(DateTime(2024, 1, 1)).inDays;
    return colorCatalog[day.abs() % colorCatalog.length];
  }

  @override
  Widget build(BuildContext context) {
    final matches = searchColorEntries(_query);
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Colora',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Ask about a color by voice',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            VoiceAssistantScreen(store: widget.store),
                      ),
                    ),
                    icon: const Icon(Icons.mic_none),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'World Color Encyclopedia',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'Discover where colors come from, what they mean, and how artists use them.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                key: const Key('color-search'),
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Search colors, hues, or HEX values',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              if (_query.isEmpty) ...[
                const SizedBox(height: 24),
                _FeaturedColorCard(
                  entry: _featured,
                  onTap: () => _openEntry(_featured),
                ),
                const SizedBox(height: 28),
                Text(
                  'Explore colors',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
              ] else ...[
                const SizedBox(height: 20),
                Text(
                  '${matches.length} color matches',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
              ],
              if (matches.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 36),
                  child: Center(
                    child: Text(
                      'No matching colors. Try a name such as indigo or a HEX value.',
                    ),
                  ),
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 1000
                        ? 5
                        : constraints.maxWidth >= 720
                        ? 4
                        : constraints.maxWidth >= 480
                        ? 3
                        : 2;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: matches.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 190,
                      ),
                      itemBuilder: (context, index) => ColorEntryCard(
                        entry: matches[index],
                        onTap: () => _openEntry(matches[index]),
                      ),
                    );
                  },
                ),
              const SizedBox(height: 24),
              Text(
                'App ID 247',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openEntry(ColorEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ColorDetailScreen(entry: entry, store: widget.store),
      ),
    );
  }
}

class _FeaturedColorCard extends StatelessWidget {
  const _FeaturedColorCard({required this.entry, required this.onTap});

  final ColorEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [colors.primaryContainer, colors.tertiaryContainer],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: entry.color,
                  borderRadius: BorderRadius.circular(22),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'COLOR OF THE DAY',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      entry.name,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Meaning: ${entry.meaning}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'History: ${entry.history}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Did you know? ${entry.fact}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward),
            ],
          ),
        ),
      ),
    );
  }
}
