import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../data/learning_articles.dart';
import '../models/art_style.dart';
import '../models/artwork.dart';
import '../services/collection_store.dart';

enum _LibrarySection { lessons, styles, artworks }

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key, required this.store});

  final CollectionStore store;

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  _LibrarySection _section = _LibrarySection.lessons;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1050),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Learn through art',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                'Browse offline guides, traditional art styles, and stories behind famous works.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              TextField(
                onChanged: (value) =>
                    setState(() => _query = value.trim().toLowerCase()),
                decoration: const InputDecoration(
                  hintText: 'Search lessons, styles, and artworks',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 16),
              SegmentedButton<_LibrarySection>(
                segments: const [
                  ButtonSegment(
                    value: _LibrarySection.lessons,
                    label: Text('Guides'),
                    icon: Icon(Icons.menu_book),
                  ),
                  ButtonSegment(
                    value: _LibrarySection.styles,
                    label: Text('Art styles'),
                    icon: Icon(Icons.brush),
                  ),
                  ButtonSegment(
                    value: _LibrarySection.artworks,
                    label: Text('Artworks'),
                    icon: Icon(Icons.image),
                  ),
                ],
                selected: {_section},
                onSelectionChanged: (selection) =>
                    setState(() => _section = selection.first),
              ),
              const SizedBox(height: 16),
              if (_section == _LibrarySection.lessons)
                _buildLessons()
              else if (_section == _LibrarySection.styles)
                _buildStyles()
              else
                _buildArtworks(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLessons() {
    final articles = learningArticles
        .where(
          (article) =>
              article.title.toLowerCase().contains(_query) ||
              article.summary.toLowerCase().contains(_query),
        )
        .toList();
    if (articles.isEmpty) return const _EmptyResults();
    return _ItemList(
      children: [
        for (final article in articles)
          _LibraryCard(
            icon: Icons.menu_book_outlined,
            title: article.title,
            subtitle: article.summary,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => LearningArticleScreen(article: article),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStyles() {
    final styles = artStyles
        .where(
          (style) =>
              style.name.toLowerCase().contains(_query) ||
              style.region.toLowerCase().contains(_query) ||
              style.description.toLowerCase().contains(_query),
        )
        .toList();
    if (styles.isEmpty) return const _EmptyResults();
    return _ItemList(
      children: [
        for (final style in styles)
          _LibraryCard(
            icon: Icons.brush_outlined,
            title: style.name,
            subtitle: style.region,
            trailing: AnimatedBuilder(
              animation: widget.store,
              builder: (context, _) => IconButton(
                tooltip: widget.store.isStyleSaved(style.id)
                    ? 'Remove saved style'
                    : 'Save style',
                onPressed: () => _toggleStyle(style),
                icon: Icon(
                  widget.store.isStyleSaved(style.id)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                ),
              ),
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    ArtStyleDetailScreen(style: style, store: widget.store),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildArtworks() {
    final artworks = famousArtworks
        .where(
          (artwork) =>
              artwork.title.toLowerCase().contains(_query) ||
              artwork.artist.toLowerCase().contains(_query) ||
              artwork.origin.toLowerCase().contains(_query),
        )
        .toList();
    if (artworks.isEmpty) return const _EmptyResults();
    return _ItemList(
      children: [
        for (final artwork in artworks)
          _LibraryCard(
            icon: Icons.image_outlined,
            title: artwork.title,
            subtitle: '${artwork.artist} · ${artwork.origin}',
            trailing: AnimatedBuilder(
              animation: widget.store,
              builder: (context, _) => IconButton(
                tooltip: widget.store.isArtworkSaved(artwork.id)
                    ? 'Remove saved artwork'
                    : 'Save artwork',
                onPressed: () => _toggleArtwork(artwork),
                icon: Icon(
                  widget.store.isArtworkSaved(artwork.id)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                ),
              ),
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    ArtworkDetailScreen(artwork: artwork, store: widget.store),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _toggleStyle(ArtStyle style) async {
    try {
      await widget.store.toggleStyle(style.id);
    } on StateError catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  Future<void> _toggleArtwork(Artwork artwork) async {
    try {
      await widget.store.toggleArtwork(artwork.id);
    } on StateError catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }
}

class _LibraryCard extends StatelessWidget {
  const _LibraryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: trailing ?? const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _ItemList extends StatelessWidget {
  const _ItemList({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(children: children);
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Center(child: Text('Nothing found. Try another search.')),
    );
  }
}

class LearningArticleScreen extends StatelessWidget {
  const LearningArticleScreen({super.key, required this.article});

  final LearningArticle article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.title)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: FutureBuilder<String>(
              future: rootBundle.loadString(article.assetPath),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'Could not load this guide: ${snapshot.error}',
                      ),
                    ),
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                return Markdown(
                  data: snapshot.data!,
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                  selectable: true,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class ArtStyleDetailScreen extends StatelessWidget {
  const ArtStyleDetailScreen({
    super.key,
    required this.style,
    required this.store,
  });

  final ArtStyle style;
  final CollectionStore store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(style.name),
        actions: [
          AnimatedBuilder(
            animation: store,
            builder: (context, _) => IconButton(
              tooltip: store.isStyleSaved(style.id)
                  ? 'Remove saved style'
                  : 'Save style',
              onPressed: () => _toggle(context),
              icon: Icon(
                store.isStyleSaved(style.id)
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(style.region, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 18),
          _DetailCard(title: 'About the tradition', body: style.description),
          _DetailCard(title: 'Materials', body: style.materials),
          _DetailCard(title: 'Common motifs', body: style.motifs),
          Text(
            'Traditions are diverse and continue to evolve through the artists and communities who practice them.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Future<void> _toggle(BuildContext context) async {
    try {
      await store.toggleStyle(style.id);
    } on StateError catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }
}

class ArtworkDetailScreen extends StatelessWidget {
  const ArtworkDetailScreen({
    super.key,
    required this.artwork,
    required this.store,
  });

  final Artwork artwork;
  final CollectionStore store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(artwork.title),
        actions: [
          AnimatedBuilder(
            animation: store,
            builder: (context, _) => IconButton(
              tooltip: store.isArtworkSaved(artwork.id)
                  ? 'Remove saved artwork'
                  : 'Save artwork',
              onPressed: () => _toggle(context),
              icon: Icon(
                store.isArtworkSaved(artwork.id)
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(artwork.artist, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(artwork.origin),
          const SizedBox(height: 18),
          _DetailCard(title: 'Color story', body: artwork.colorStory),
        ],
      ),
    );
  }

  Future<void> _toggle(BuildContext context) async {
    try {
      await store.toggleArtwork(artwork.id);
    } on StateError catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(body),
          ],
        ),
      ),
    );
  }
}
