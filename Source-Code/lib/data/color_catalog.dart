import 'package:material_ui/material_ui.dart';

import '../models/color_entry.dart';

const colorCatalog = <ColorEntry>[
  ColorEntry(
    id: 'ultramarine',
    name: 'Ultramarine',
    hex: '#3F51B5',
    family: 'Blue',
    origin: 'Historically made from lapis lazuli, a stone mined in regions of present-day Afghanistan.',
    history: 'Ground lapis lazuli produced a prized blue pigment that moved through trade networks and was used in manuscripts and European painting.',
    meaning: 'Blue can suggest distance, calm, authority, or spirituality in particular settings; associations are not universal.',
    artisticUses: 'Use it for deep skies, cool shadows, and luminous accents against warm earth colors.',
    fact: 'Natural ultramarine was once costly enough to be reserved for important passages in some paintings.',
    aliases: ['lapis blue', 'deep blue'],
  ),
  ColorEntry(
    id: 'vermilion',
    name: 'Vermilion',
    hex: '#E34234',
    family: 'Red',
    origin: 'Historically associated with cinnabar, a mercury sulfide mineral, and later synthetic production.',
    history: 'Cinnabar-based reds appear in art across several ancient societies. Synthetic vermilion later made a related bright red more available.',
    meaning: 'Red may communicate energy, celebration, danger, or status depending on the culture and context.',
    artisticUses: 'Use as a small focal accent, in warm underpainting, or beside its complementary green.',
    fact: 'Cinnabar and some historic red pigments are hazardous; never grind or handle them without conservation-grade safety practices.',
    aliases: ['cinnabar red', 'bright red'],
  ),
  ColorEntry(
    id: 'indigo',
    name: 'Indigo',
    hex: '#3F00FF',
    family: 'Blue-violet',
    origin: 'A blue dye traditionally extracted from Indigofera plants in multiple regions.',
    history: 'Indigo dyeing developed in different places and became part of long-distance trade, textile practice, and local craft knowledge.',
    meaning: 'Indigo carries different associations across communities; describe each tradition in its own context.',
    artisticUses: 'Use it for dark blue passages, textile studies, layered washes, and contrast with yellow-orange hues.',
    fact: 'The blue color develops as the reduced dye solution meets oxygen during the dyeing process.',
    aliases: ['indigo blue'],
  ),
  ColorEntry(
    id: 'ochre',
    name: 'Yellow Ochre',
    hex: '#C99736',
    family: 'Earth yellow',
    origin:
        'A naturally occurring earth pigment colored mainly by iron oxides.',
    history: 'Ochres have been used for a very long time in painting and decoration because they are widespread and can be prepared from earth.',
    meaning: 'Earth yellows often feel warm or grounded in design, though symbolism changes by setting.',
    artisticUses: 'Use it for warm underpainting, skin-tone mixtures, landscapes, and muted golden accents.',
    fact: 'Heating some yellow ochres changes the iron oxide and produces redder tones.',
    aliases: ['yellow earth', 'earth yellow'],
  ),
  ColorEntry(
    id: 'madder',
    name: 'Madder Red',
    hex: '#A84445',
    family: 'Red',
    origin: 'A traditional dye obtained from the roots of madder plants.',
    history: 'Madder-root dyes were used in textiles and painting across several regions and periods.',
    meaning: 'Red shades can signal many things—from vitality to mourning—depending on the tradition.',
    artisticUses:
        'Use it in layered glazes, textile palettes, and warm shadow mixtures.',
    fact: 'Madder contains alizarin and related colorants that helped inspire synthetic dyes.',
    aliases: ['madder lake', 'root red'],
  ),
  ColorEntry(
    id: 'malachite',
    name: 'Malachite Green',
    hex: '#16876B',
    family: 'Green',
    origin: 'A green pigment historically prepared from the copper carbonate mineral malachite.',
    history: 'Ground malachite appears in historical painting traditions; its particle size and preparation affect the resulting green.',
    meaning: 'Green can evoke plants, renewal, wealth, or other ideas that vary widely by culture.',
    artisticUses: 'Use it for foliage, jewel-like accents, and contrasts with red or pink.',
    fact: 'The mineral’s banded green appearance comes from natural variation in its formation.',
    aliases: ['mineral green'],
  ),
  ColorEntry(
    id: 'prussian-blue',
    name: 'Prussian Blue',
    hex: '#123B5D',
    family: 'Blue',
    origin: 'A synthetic iron-based pigment developed in early 18th-century Europe.',
    history: 'Its arrival expanded the range of affordable deep blues available to artists and printmakers.',
    meaning: 'Dark blue may feel formal, quiet, or dramatic depending on its neighbors and use.',
    artisticUses: 'Use it for deep shadows, night skies, and cool mixtures with white or yellow.',
    fact: 'Prussian blue became important in European painting and in Japanese woodblock prints.',
    aliases: ['Berlin blue', 'deep navy'],
  ),
  ColorEntry(
    id: 'cochineal',
    name: 'Cochineal Crimson',
    hex: '#A71940',
    family: 'Red',
    origin: 'A crimson colorant obtained from cochineal insects native to the Americas.',
    history: 'After European colonization, cochineal became a major traded dye and pigment, connecting Indigenous knowledge with global commerce.',
    meaning: 'Crimson can suggest ceremony, power, or devotion in specific settings, not as a universal rule.',
    artisticUses: 'Use it for rich textile palettes and as a strong accent beside pale greens or warm neutrals.',
    fact: 'The colorant is carminic acid, and the dye can shift with processing and mordants.',
    aliases: ['cochineal red', 'crimson'],
  ),
  ColorEntry(
    id: 'tyrian-purple',
    name: 'Tyrian Purple',
    hex: '#6A235D',
    family: 'Purple',
    origin: 'A historic dye associated with certain Mediterranean sea snails.',
    history: 'Producing the dye required many mollusks, making the color labor-intensive and strongly associated with trade and status in antiquity.',
    meaning: 'Purple has been linked to many different ideas, including power and ritual, in specific societies.',
    artisticUses: 'Use it as a regal focal color or pair it with warm gold and cool teal.',
    fact: 'Some purple dyes can change appearance in sunlight, shifting toward bluer tones.',
    aliases: ['sea purple', 'ancient purple'],
  ),
  ColorEntry(
    id: 'turmeric',
    name: 'Turmeric Yellow',
    hex: '#E5A91A',
    family: 'Yellow',
    origin: 'A yellow colorant from the rhizome of the turmeric plant.',
    history: 'Turmeric has long been used as a culinary spice and in regional textile and decorative practices.',
    meaning: 'Its associations differ across South Asian traditions and everyday uses.',
    artisticUses: 'Use it for luminous warm accents and to explore yellow-violet contrast.',
    fact: 'Turmeric’s color comes mainly from curcumin and can fade with prolonged light exposure.',
    aliases: ['curcumin yellow'],
  ),
  ColorEntry(
    id: 'carbon-black',
    name: 'Carbon Black',
    hex: '#292629',
    family: 'Black',
    origin: 'Made from finely divided carbon produced by burning organic material or oils.',
    history: 'Soot-based blacks have been used in inks, drawings, and paintings in many cultures.',
    meaning: 'Black can signal elegance, grief, protection, or formality depending on context.',
    artisticUses: 'Use it for line work and deep values; mix with a color to create a chromatic dark.',
    fact: 'Different production methods create blacks with different particle sizes and undertones.',
    aliases: ['lamp black', 'soot black'],
  ),
  ColorEntry(
    id: 'titanium-white',
    name: 'Titanium White',
    hex: '#F5F1E8',
    family: 'White',
    origin: 'A modern white pigment made primarily from titanium dioxide.',
    history: 'Titanium white became widely used in artists’ paints during the 20th century.',
    meaning: 'White has varied meanings across cultures and occasions and should be described contextually.',
    artisticUses: 'Use it for highlights, opacity, tinting, and value studies.',
    fact: 'Its strong covering power makes it useful for opaque paint applications.',
    aliases: ['opaque white'],
  ),
  ColorEntry(
    id: 'saffron',
    name: 'Saffron',
    hex: '#F4A340',
    family: 'Orange',
    origin:
        'A warm hue named for the dried stigmas of the Crocus sativus flower.',
    history: 'Saffron has been valued as a spice and dye; its production is labor intensive.',
    meaning: 'Saffron and orange hues hold particular meanings in different religious, regional, and national contexts.',
    artisticUses: 'Use it for warm highlights, fabric studies, and lively contrasts with indigo.',
    fact: 'Each saffron crocus flower yields only a few stigmas that must be collected by hand.',
    aliases: ['saffron orange'],
  ),
  ColorEntry(
    id: 'jade',
    name: 'Jade Green',
    hex: '#329B78',
    family: 'Green',
    origin: 'A green named after jade stones, which include distinct mineral varieties.',
    history: 'Jade has been worked into objects and ornaments in many societies over millennia.',
    meaning: 'Meanings connected to jade differ across cultures and cannot be reduced to one symbolism.',
    artisticUses: 'Use it as a balanced green accent beside cream, charcoal, or soft coral.',
    fact: '“Jade” can refer to nephrite or jadeite, which are different minerals.',
    aliases: ['jade'],
  ),
  ColorEntry(
    id: 'teal',
    name: 'Teal',
    hex: '#148C86',
    family: 'Blue-green',
    origin: 'A blue-green hue named after the colored patch on the Eurasian teal duck.',
    history: 'The color name became common in modern English color descriptions and design.',
    meaning:
        'Teal can feel calm or contemporary in design, depending on context.',
    artisticUses:
        'Use it as a cool counterpoint to coral, orange, or warm earth colors.',
    fact: 'Teal sits between blue and green, so small hue shifts change its overall character.',
    aliases: ['blue-green'],
  ),
  ColorEntry(
    id: 'coral',
    name: 'Coral',
    hex: '#EF8068',
    family: 'Orange-red',
    origin: 'A hue named for the varied warm colors of coral skeletons.',
    history: 'Coral shades appear in modern decorative arts, textiles, and digital palettes.',
    meaning: 'Warm pink-orange shades can feel lively or gentle depending on saturation and surrounding colors.',
    artisticUses: 'Use it to warm a blue-green palette or draw attention to small details.',
    fact: 'Natural coral is not a single uniform hue; it ranges across pinks, reds, oranges, and more.',
    aliases: ['coral pink'],
  ),
  ColorEntry(
    id: 'rose',
    name: 'Rose',
    hex: '#D77A98',
    family: 'Pink',
    origin: 'A family of pink-red hues named after the flower.',
    history:
        'Rose pigments and dyes have varied by material, region, and period.',
    meaning: 'Pink associations have changed over time and differ by community and context.',
    artisticUses: 'Use it for soft focal points, warm skin mixtures, and contrast against sage green.',
    fact: 'A small amount of blue can cool rose; a little yellow can make it more peach-like.',
    aliases: ['dusty rose'],
  ),
];

Color colorFromHex(String value) {
  final hex = value.replaceAll('#', '').trim();
  if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(hex)) {
    throw FormatException(
      'Enter a six-digit HEX color such as #7556D9.',
      value,
    );
  }
  return Color(int.parse(hex, radix: 16) | 0xFF000000);
}

String hexFromColor(Color color) {
  final value = color.toARGB32() & 0xFFFFFF;
  return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

ColorEntry closestColorEntry(Color color) {
  ColorEntry closest = colorCatalog.first;
  var bestDistance = double.infinity;
  for (final entry in colorCatalog) {
    final dr = ((color.r - entry.color.r) * 255).round();
    final dg = ((color.g - entry.color.g) * 255).round();
    final db = ((color.b - entry.color.b) * 255).round();
    final distance = 0.30 * dr * dr + 0.59 * dg * dg + 0.11 * db * db;
    if (distance < bestDistance) {
      bestDistance = distance;
      closest = entry;
    }
  }
  return closest;
}

List<ColorEntry> searchColorEntries(String query) {
  final normalized = query.trim().toLowerCase();
  if (normalized.isEmpty) return colorCatalog;
  return colorCatalog.where((entry) => entry.matches(normalized)).toList();
}

ColorEntry? colorEntryFromQuestion(String question) {
  final query = question.toLowerCase();
  for (final entry in colorCatalog) {
    if (entry.matches(query)) return entry;
  }
  return colorCatalog.where((entry) {
    return query.contains(entry.name.toLowerCase()) ||
        entry.family.toLowerCase().split(RegExp(r'[- ]')).any(query.contains) ||
        entry.aliases.any((alias) => query.contains(alias.toLowerCase()));
  }).firstOrNull;
}
