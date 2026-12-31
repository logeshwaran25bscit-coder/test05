import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/color_catalog.dart';
import '../models/art_style.dart';
import '../models/artwork.dart';
import '../models/saved_artwork_image.dart';
import '../models/saved_palette.dart';
import '../services/collection_store.dart';
import '../widgets/color_entry_card.dart';
import 'color_detail_screen.dart';
import 'learning_screen.dart';

enum _CollectionSection { colors, styles, artworks, palettes, images }

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({super.key, required this.store});

  final CollectionStore store;

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  _CollectionSection _section = _CollectionSection.colors;
  bool _pickingImage = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1050),
          child: AnimatedBuilder(
            animation: widget.store,
            builder: (context, _) {
              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text(
                    'My collection',
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Your favorites and creative work stay on this device.',
                  ),
                  const SizedBox(height: 18),
                  SegmentedButton<_CollectionSection>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(
                        value: _CollectionSection.colors,
                        label: Text('Colors'),
                      ),
                      ButtonSegment(
                        value: _CollectionSection.styles,
                        label: Text('Styles'),
                      ),
                      ButtonSegment(
                        value: _CollectionSection.artworks,
                        label: Text('Artworks'),
                      ),
                      ButtonSegment(
                        value: _CollectionSection.palettes,
                        label: Text('Palettes'),
                      ),
                      ButtonSegment(
                        value: _CollectionSection.images,
                        label: Text('Images'),
                      ),
                    ],
                    selected: {_section},
                    onSelectionChanged: (selection) =>
                        setState(() => _section = selection.first),
                  ),
                  const SizedBox(height: 18),
                  if (_section == _CollectionSection.colors)
                    _buildColors()
                  else if (_section == _CollectionSection.styles)
                    _buildStyles()
                  else if (_section == _CollectionSection.artworks)
                    _buildArtworks()
                  else if (_section == _CollectionSection.palettes)
                    _buildPalettes()
                  else
                    _buildImages(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildColors() {
    final entries = colorCatalog
        .where((entry) => widget.store.isColorSaved(entry.id))
        .toList();
    if (entries.isEmpty) {
      return const _EmptyCollection(message: 'Saved colors will appear here.');
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 850
            ? 4
            : constraints.maxWidth >= 560
            ? 3
            : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: entries.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 190,
          ),
          itemBuilder: (context, index) => ColorEntryCard(
            entry: entries[index],
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ColorDetailScreen(
                  entry: entries[index],
                  store: widget.store,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStyles() {
    final styles = artStyles
        .where((style) => widget.store.isStyleSaved(style.id))
        .toList();
    if (styles.isEmpty) {
      return const _EmptyCollection(
        message: 'Saved art styles will appear here.',
      );
    }
    return Column(
      children: [
        for (final style in styles)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.brush_outlined),
              title: Text(style.name),
              subtitle: Text(style.region),
              trailing: IconButton(
                tooltip: 'Remove saved style',
                onPressed: () =>
                    _remove(() => widget.store.toggleStyle(style.id)),
                icon: const Icon(Icons.bookmark),
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      ArtStyleDetailScreen(style: style, store: widget.store),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildArtworks() {
    final artworks = famousArtworks
        .where((artwork) => widget.store.isArtworkSaved(artwork.id))
        .toList();
    if (artworks.isEmpty) {
      return const _EmptyCollection(
        message: 'Saved artworks will appear here.',
      );
    }
    return Column(
      children: [
        for (final artwork in artworks)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.image_outlined),
              title: Text(artwork.title),
              subtitle: Text(artwork.artist),
              trailing: IconButton(
                tooltip: 'Remove saved artwork',
                onPressed: () =>
                    _remove(() => widget.store.toggleArtwork(artwork.id)),
                icon: const Icon(Icons.bookmark),
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ArtworkDetailScreen(
                    artwork: artwork,
                    store: widget.store,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPalettes() {
    if (widget.store.savedPalettes.isEmpty) {
      return const _EmptyCollection(
        message: 'Palettes you create will appear here.',
      );
    }
    return Column(
      children: [
        for (final palette in widget.store.savedPalettes)
          _PaletteCard(
            palette: palette,
            onRemove: () =>
                _remove(() => widget.store.removePalette(palette.id)),
          ),
      ],
    );
  }

  Widget _buildImages() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: _pickingImage ? null : _pickImage,
          icon: _pickingImage
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.add_photo_alternate_outlined),
          label: Text(
            _pickingImage ? 'Adding image...' : 'Add image from device',
          ),
        ),
        const SizedBox(height: 14),
        if (widget.store.savedImages.isEmpty)
          const _EmptyCollection(
            message: 'Images you add will be stored in this collection on your device.',
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 850
                  ? 4
                  : constraints.maxWidth >= 560
                  ? 3
                  : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.store.savedImages.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 210,
                ),
                itemBuilder: (context, index) {
                  final image = widget.store.savedImages[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Image.memory(
                            base64Decode(image.base64Bytes),
                            fit: BoxFit.cover,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          title: Text(
                            image.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: IconButton(
                            tooltip: 'Remove image',
                            onPressed: () => _remove(
                              () => widget.store.removeImage(image.id),
                            ),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
      ],
    );
  }

  Future<void> _pickImage() async {
    setState(() => _pickingImage = true);
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1400,
        imageQuality: 82,
      );
      if (file == null) return;
      final original = await file.readAsBytes();
      final decoded = img.decodeImage(original);
      if (decoded == null) {
        throw FormatException('The selected image format could not be read.');
      }
      final resized = decoded.width > 1200
          ? img.copyResize(decoded, width: 1200)
          : decoded;
      final compressed = img.encodeJpg(resized, quality: 72);
      if (compressed.length > 180 * 1024) {
        throw StateError(
          'This image is too large for the local collection. Choose a smaller image.',
        );
      }
      await widget.store.saveImage(
        SavedArtworkImage(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: file.name,
          base64Bytes: base64Encode(compressed),
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Image added to your collection on this device.'),
        ),
      );
    } on PlatformException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not pick the image: ${error.message ?? error.code}',
          ),
        ),
      );
    } on FormatException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } on StateError catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message.toString())));
    } finally {
      if (mounted) setState(() => _pickingImage = false);
    }
  }

  Future<void> _remove(Future<void> Function() action) async {
    try {
      await action();
    } on StateError catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message.toString())));
    }
  }
}

class _PaletteCard extends StatelessWidget {
  const _PaletteCard({required this.palette, required this.onRemove});

  final SavedPalette palette;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        palette.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        palette.harmony,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Remove palette',
                  onPressed: onRemove,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final hex in palette.hexColors) _PaletteColor(hex: hex),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PaletteColor extends StatelessWidget {
  const _PaletteColor({required this.hex});

  final String hex;

  @override
  Widget build(BuildContext context) {
    final color = colorFromHex(hex);
    return Tooltip(
      message: hex,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}

class _EmptyCollection extends StatelessWidget {
  const _EmptyCollection({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 34),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.collections_bookmark_outlined,
              size: 38,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 10),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
