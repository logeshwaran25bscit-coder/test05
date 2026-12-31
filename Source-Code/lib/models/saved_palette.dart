class SavedPalette {
  const SavedPalette({
    required this.id,
    required this.name,
    required this.hexColors,
    required this.harmony,
  });

  final String id;
  final String name;
  final List<String> hexColors;
  final String harmony;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'hexColors': hexColors,
    'harmony': harmony,
  };

  factory SavedPalette.fromJson(Map<String, Object?> json) => SavedPalette(
    id: json['id']! as String,
    name: json['name']! as String,
    hexColors: (json['hexColors']! as List<Object?>).cast<String>(),
    harmony: json['harmony']! as String,
  );
}
