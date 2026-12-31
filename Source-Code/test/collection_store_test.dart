import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:colora/models/saved_artwork_image.dart';
import 'package:colora/models/saved_palette.dart';
import 'package:colora/services/collection_store.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Favorites and palettes persist across store instances', () async {
    final store = await CollectionStore.create();
    await store.toggleColor('indigo');
    await store.toggleArtwork('starry-night');
    await store.savePalette(
      const SavedPalette(
        id: 'palette-1',
        name: 'Evening',
        hexColors: ['#123456', '#ABCDEF'],
        harmony: 'Analogous',
      ),
    );

    final reloaded = await CollectionStore.create();
    expect(reloaded.isColorSaved('indigo'), isTrue);
    expect(reloaded.isArtworkSaved('starry-night'), isTrue);
    expect(reloaded.savedPalettes.single.name, 'Evening');
  });

  test('Local image collection enforces its item cap', () async {
    final store = await CollectionStore.create();
    for (var index = 0; index < 8; index++) {
      await store.saveImage(
        SavedArtworkImage(
          id: 'image-$index',
          name: 'Image $index',
          base64Bytes: 'dGVzdA==',
        ),
      );
    }

    await expectLater(
      store.saveImage(
        const SavedArtworkImage(
          id: 'image-over-limit',
          name: 'Too many',
          base64Bytes: 'dGVzdA==',
        ),
      ),
      throwsA(isA<StateError>()),
    );
  });
}
