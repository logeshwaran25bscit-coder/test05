import 'package:material_ui/material_ui.dart';

enum PaletteHarmony {
  complementary('Complementary'),
  analogous('Analogous'),
  triadic('Triadic'),
  splitComplementary('Split-complementary'),
  monochromatic('Monochromatic');

  const PaletteHarmony(this.label);

  final String label;
}

List<Color> generatePalette(Color base, PaletteHarmony harmony) {
  final hsl = HSLColor.fromColor(base);
  switch (harmony) {
    case PaletteHarmony.complementary:
      return [_withHue(hsl, 0), _withHue(hsl, 180)];
    case PaletteHarmony.analogous:
      return [_withHue(hsl, -30), _withHue(hsl, 0), _withHue(hsl, 30)];
    case PaletteHarmony.triadic:
      return [_withHue(hsl, 0), _withHue(hsl, 120), _withHue(hsl, 240)];
    case PaletteHarmony.splitComplementary:
      return [_withHue(hsl, 0), _withHue(hsl, 150), _withHue(hsl, 210)];
    case PaletteHarmony.monochromatic:
      return [
        hsl
            .withLightness((hsl.lightness - 0.24).clamp(0.08, 0.9).toDouble())
            .toColor(),
        hsl
            .withLightness((hsl.lightness - 0.10).clamp(0.08, 0.9).toDouble())
            .toColor(),
        base,
        hsl
            .withLightness((hsl.lightness + 0.14).clamp(0.1, 0.96).toDouble())
            .toColor(),
      ];
  }
}

Color _withHue(HSLColor base, double offset) {
  final hue = (base.hue + offset) % 360;
  return base.withHue(hue < 0 ? hue + 360 : hue).toColor();
}
