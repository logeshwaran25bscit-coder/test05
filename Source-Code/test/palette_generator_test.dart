import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:colora/data/color_catalog.dart';
import 'package:colora/services/palette_generator.dart';

void main() {
  test('Complementary palette rotates the base hue by 180 degrees', () {
    final palette = generatePalette(
      const Color(0xFF7556D9),
      PaletteHarmony.complementary,
    );

    expect(palette, hasLength(2));
    final baseHue = HSLColor.fromColor(palette.first).hue;
    final complementHue = HSLColor.fromColor(palette.last).hue;
    expect((complementHue - baseHue).abs(), closeTo(180, 0.01));
  });

  test('Color questions resolve named entries from a full sentence', () {
    expect(
      colorEntryFromQuestion('What is the history of indigo?')?.id,
      'indigo',
    );
    expect(colorEntryFromQuestion('What does blue mean?')?.id, 'ultramarine');
    expect(colorEntryFromQuestion('Tell me about unknown-color'), isNull);
  });
}
