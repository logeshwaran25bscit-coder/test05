import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/color_catalog.dart';
import '../models/color_entry.dart';
import '../models/saved_palette.dart';
import '../services/collection_store.dart';
import '../services/palette_generator.dart';
import '../widgets/gradient_button.dart';
import 'color_detail_screen.dart';

enum _CreateMode { palette, mixer }

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key, required this.store});

  final CollectionStore store;

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _paletteName = TextEditingController(text: 'My color palette');
  _CreateMode _mode = _CreateMode.palette;
  String _baseColorId = 'ultramarine';
  String _firstColorId = 'vermilion';
  String _secondColorId = 'ultramarine';
  String _artUse = 'Painting';
  PaletteHarmony _harmony = PaletteHarmony.analogous;
  double _mixAmount = 0.5;
  bool _saving = false;

  ColorEntry get _base =>
      colorCatalog.firstWhere((entry) => entry.id == _baseColorId);
  ColorEntry get _first =>
      colorCatalog.firstWhere((entry) => entry.id == _firstColorId);
  ColorEntry get _second =>
      colorCatalog.firstWhere((entry) => entry.id == _secondColorId);
  Color get _mixedColor => Color.lerp(_first.color, _second.color, _mixAmount)!;

  @override
  void dispose() {
    _paletteName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Create with color',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              const Text(
                'Build a palette for your next artwork or mix shades digitally.',
              ),
              const SizedBox(height: 20),
              SegmentedButton<_CreateMode>(
                segments: const [
                  ButtonSegment(
                    value: _CreateMode.palette,
                    label: Text('Palette maker'),
                    icon: Icon(Icons.auto_awesome),
                  ),
                  ButtonSegment(
                    value: _CreateMode.mixer,
                    label: Text('Color mixer'),
                    icon: Icon(Icons.blender_outlined),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: (selection) =>
                    setState(() => _mode = selection.first),
              ),
              const SizedBox(height: 20),
              if (_mode == _CreateMode.palette)
                _buildPaletteMaker()
              else
                _buildMixer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaletteMaker() {
    final palette = generatePalette(_base.color, _harmony);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          initialValue: _baseColorId,
          decoration: const InputDecoration(labelText: 'Starting color'),
          items: [
            for (final entry in colorCatalog)
              DropdownMenuItem(
                value: entry.id,
                child: Row(
                  children: [
                    CircleAvatar(radius: 10, backgroundColor: entry.color),
                    const SizedBox(width: 10),
                    Text(entry.name),
                  ],
                ),
              ),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _baseColorId = value);
          },
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<PaletteHarmony>(
          initialValue: _harmony,
          decoration: const InputDecoration(labelText: 'Color harmony'),
          items: [
            for (final harmony in PaletteHarmony.values)
              DropdownMenuItem(value: harmony, child: Text(harmony.label)),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _harmony = value);
          },
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          initialValue: _artUse,
          decoration: const InputDecoration(labelText: 'Made for'),
          items: const [
            DropdownMenuItem(value: 'Painting', child: Text('Painting')),
            DropdownMenuItem(
              value: 'Illustration',
              child: Text('Illustration'),
            ),
            DropdownMenuItem(value: 'Mandala', child: Text('Mandala')),
            DropdownMenuItem(
              value: 'Textile design',
              child: Text('Textile design'),
            ),
            DropdownMenuItem(
              value: 'Poster design',
              child: Text('Poster design'),
            ),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _artUse = value);
          },
        ),
        const SizedBox(height: 18),
        Text(
          '${_harmony.label} palette for $_artUse',
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        _PaletteSwatches(
          colors: palette,
          onTap: (color) => _openColor(closestColorEntry(color)),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _paletteName,
          decoration: const InputDecoration(labelText: 'Collection name'),
        ),
        const SizedBox(height: 14),
        GradientButton(
          label: _saving ? 'Saving...' : 'Save palette',
          icon: Icons.bookmark_add_outlined,
          onPressed: _saving ? null : () => _savePalette(palette),
        ),
      ],
    );
  }

  Widget _buildMixer() {
    final closest = closestColorEntry(_mixedColor);
    final resultHex = hexFromColor(_mixedColor);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ColorDropdown(
          label: 'First color',
          value: _firstColorId,
          onChanged: (value) => setState(() => _firstColorId = value),
        ),
        const SizedBox(height: 12),
        _ColorDropdown(
          label: 'Second color',
          value: _secondColorId,
          onChanged: (value) => setState(() => _secondColorId = value),
        ),
        const SizedBox(height: 18),
        Text('Mix ratio', style: Theme.of(context).textTheme.titleMedium),
        Slider(
          value: _mixAmount,
          min: 0,
          max: 1,
          divisions: 20,
          label: '${(_mixAmount * 100).round()}% ${_second.name}',
          onChanged: (value) => setState(() => _mixAmount = value),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(_first.name), Text(_second.name)],
        ),
        const SizedBox(height: 14),
        Card(
          child: InkWell(
            onTap: () => _openColor(closest),
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: _mixedColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mixed shade',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        SelectableText(resultHex),
                        Text('Closest encyclopedia color: ${closest.name}'),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy HEX',
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: resultHex));
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$resultHex copied')),
                      );
                    },
                    icon: const Icon(Icons.copy),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        GradientButton(
          label: _saving ? 'Saving...' : 'Save mixed shade',
          icon: Icons.bookmark_add_outlined,
          onPressed: _saving
              ? null
              : () => _savePalette([
                  _first.color,
                  _second.color,
                  _mixedColor,
                ], name: 'Mixed shades'),
        ),
      ],
    );
  }

  Future<void> _savePalette(List<Color> colors, {String? name}) async {
    final paletteName = (name ?? _paletteName.text).trim();
    if (paletteName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a name for this palette.')),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.store.savePalette(
        SavedPalette(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: paletteName,
          hexColors: colors.map(hexFromColor).toList(),
          harmony: _mode == _CreateMode.palette
              ? '${_harmony.label} · $_artUse'
              : 'Digital mix',
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Palette saved to your collection.')),
      );
    } on StateError catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _openColor(ColorEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ColorDetailScreen(entry: entry, store: widget.store),
      ),
    );
  }
}

class _ColorDropdown extends StatelessWidget {
  const _ColorDropdown({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final entry in colorCatalog)
          DropdownMenuItem(
            value: entry.id,
            child: Row(
              children: [
                CircleAvatar(radius: 10, backgroundColor: entry.color),
                const SizedBox(width: 10),
                Text(entry.name),
              ],
            ),
          ),
      ],
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
    );
  }
}

class _PaletteSwatches extends StatelessWidget {
  const _PaletteSwatches({required this.colors, required this.onTap});

  final List<Color> colors;
  final ValueChanged<Color> onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final color in colors)
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => onTap(color),
            child: Container(
              width: 110,
              height: 108,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.all(10),
              child: Text(
                hexFromColor(color),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color:
                      ThemeData.estimateBrightnessForColor(color) ==
                          Brightness.dark
                      ? Colors.white
                      : Colors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
