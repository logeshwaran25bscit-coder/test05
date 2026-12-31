import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/saved_artwork_image.dart';
import '../models/saved_palette.dart';

class CollectionStore extends ChangeNotifier {
  CollectionStore(this._preferences) {
    _loadSet('favoriteColors', favoriteColorIds);
    _loadSet('favoriteArtworks', favoriteArtworkIds);
    _loadSet('favoriteStyles', favoriteStyleIds);
    _loadObjects('savedPalettes', savedPalettes, SavedPalette.fromJson);
    _loadObjects('savedImages', savedImages, SavedArtworkImage.fromJson);
  }

  final SharedPreferences _preferences;
  final Set<String> favoriteColorIds = {};
  final Set<String> favoriteArtworkIds = {};
  final Set<String> favoriteStyleIds = {};
  final List<SavedPalette> savedPalettes = [];
  final List<SavedArtworkImage> savedImages = [];

  static Future<CollectionStore> create() async {
    return CollectionStore(await SharedPreferences.getInstance());
  }

  bool isColorSaved(String id) => favoriteColorIds.contains(id);
  bool isArtworkSaved(String id) => favoriteArtworkIds.contains(id);
  bool isStyleSaved(String id) => favoriteStyleIds.contains(id);

  Future<void> toggleColor(String id) =>
      _toggleSet('favoriteColors', favoriteColorIds, id);

  Future<void> toggleArtwork(String id) =>
      _toggleSet('favoriteArtworks', favoriteArtworkIds, id);

  Future<void> toggleStyle(String id) =>
      _toggleSet('favoriteStyles', favoriteStyleIds, id);

  Future<void> savePalette(SavedPalette palette) async {
    if (savedPalettes.any((item) => item.id == palette.id)) return;
    final updated = [...savedPalettes, palette];
    await _saveObjects('savedPalettes', updated);
    savedPalettes
      ..clear()
      ..addAll(updated);
    notifyListeners();
  }

  Future<void> removePalette(String id) async {
    final updated = savedPalettes.where((palette) => palette.id != id).toList();
    await _saveObjects('savedPalettes', updated);
    savedPalettes
      ..clear()
      ..addAll(updated);
    notifyListeners();
  }

  Future<void> saveImage(SavedArtworkImage image) async {
    if (savedImages.length >= 8) {
      throw StateError(
        'The local image collection is full. Remove an image before adding another.',
      );
    }
    if (savedImages.any((item) => item.id == image.id)) return;
    if (base64Decode(image.base64Bytes).length > 180 * 1024) {
      throw StateError('The image is too large for the local collection.');
    }
    final updated = [...savedImages, image];
    await _saveObjects('savedImages', updated);
    savedImages
      ..clear()
      ..addAll(updated);
    notifyListeners();
  }

  Future<void> removeImage(String id) async {
    final updated = savedImages.where((image) => image.id != id).toList();
    await _saveObjects('savedImages', updated);
    savedImages
      ..clear()
      ..addAll(updated);
    notifyListeners();
  }

  Future<void> _toggleSet(String key, Set<String> values, String id) async {
    final updated = {...values};
    if (!updated.add(id)) updated.remove(id);
    await _saveString(key, jsonEncode(updated.toList()));
    values
      ..clear()
      ..addAll(updated);
    notifyListeners();
  }

  Future<void> _saveObjects<T>(String key, List<T> objects) {
    return _saveString(
      key,
      jsonEncode(
        objects.map((object) {
          if (object is SavedPalette) return object.toJson();
          if (object is SavedArtworkImage) return object.toJson();
          throw StateError(
            'Unsupported collection item: ${object.runtimeType}',
          );
        }).toList(),
      ),
    );
  }

  Future<void> _saveString(String key, String value) async {
    if (!await _preferences.setString('colora.$key', value)) {
      throw StateError('Could not save $key to local storage.');
    }
  }

  void _loadSet(String key, Set<String> destination) {
    final data = _readJsonList(key);
    destination.addAll(data.cast<String>());
  }

  void _loadObjects<T>(
    String key,
    List<T> destination,
    T Function(Map<String, Object?>) parse,
  ) {
    final data = _readJsonList(key);
    destination.addAll(
      data.map((item) => parse((item as Map).cast<String, Object?>())),
    );
  }

  List<Object?> _readJsonList(String key) {
    final stored = _preferences.getString('colora.$key');
    if (stored == null) return [];
    final decoded = jsonDecode(stored);
    if (decoded is! List<Object?>) {
      throw FormatException('Stored $key data is not a list.');
    }
    return decoded;
  }
}
