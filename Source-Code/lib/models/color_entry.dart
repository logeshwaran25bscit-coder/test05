import 'package:material_ui/material_ui.dart';

class ColorEntry {
  const ColorEntry({
    required this.id,
    required this.name,
    required this.hex,
    required this.family,
    required this.origin,
    required this.history,
    required this.meaning,
    required this.artisticUses,
    required this.fact,
    this.aliases = const [],
  });

  final String id;
  final String name;
  final String hex;
  final String family;
  final String origin;
  final String history;
  final String meaning;
  final String artisticUses;
  final String fact;
  final List<String> aliases;

  Color get color => Color(int.parse(hex.substring(1), radix: 16) | 0xFF000000);

  bool matches(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return name.toLowerCase().contains(normalized) ||
        family.toLowerCase().contains(normalized) ||
        hex.toLowerCase().contains(normalized) ||
        aliases.any((alias) => alias.toLowerCase().contains(normalized));
  }
}
