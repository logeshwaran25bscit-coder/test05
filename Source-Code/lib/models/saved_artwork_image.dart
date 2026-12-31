class SavedArtworkImage {
  const SavedArtworkImage({
    required this.id,
    required this.name,
    required this.base64Bytes,
  });

  final String id;
  final String name;
  final String base64Bytes;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'base64Bytes': base64Bytes,
  };

  factory SavedArtworkImage.fromJson(Map<String, Object?> json) =>
      SavedArtworkImage(
        id: json['id']! as String,
        name: json['name']! as String,
        base64Bytes: json['base64Bytes']! as String,
      );
}
