# Colora

![Colora app icon](assets/icon.png)

Colora is an offline-first Flutter app for learning about art coloring, exploring color history, and creating palettes.

| App details | Value |
|---|---|
| **App name** | Colora |
| **App ID** | `247` |
| **Platforms** | Android and web |
| **Android application ID** | `com.example.colora` |
| **Content and collections** | Bundled reference data and on-device storage |

> App ID `247` is the product identifier. The Android application ID is the package-style identifier used by Android.

## End Users

- Artists, illustrators, designers, and crafters looking for color references and palette inspiration.
- Students and educators learning about color, art styles, and cultural context.
- Hobbyists who want to identify, compare, mix, and save colors for creative projects.

## Features

- **World Color Encyclopedia:** Search curated color entries for their origin, history, meaning, artistic uses, and facts. Each day features one color.
- **Color discovery:** Sample the center of a live camera preview, match it to the closest catalog color, and open that encyclopedia entry. A HEX input is available when camera sampling is unavailable.
- **Art learning:** Browse 27 bundled guides, eight traditional art-style references, and twelve artwork color stories. Guides are available offline.
- **Palette maker:** Generate complementary, analogous, triadic, split-complementary, and monochromatic palettes for painting, illustration, mandala, textile, or poster work.
- **Digital mixer:** Blend two catalog colors, inspect the resulting HEX shade, and find its closest encyclopedia color.
- **Voice questions:** Ask about a named color by speaking or typing. Answers use the bundled encyclopedia; device speech recognition and text-to-speech are used when supported.
- **Personal collection:** Save colors, art styles, artwork references, palettes, and selected images locally on the device.
- **Responsive design:** Purple and teal accents, rounded cards, gradient actions, a navigation rail on wide layouts, and bottom navigation on phones.

## Technical Flow

1. `Source-Code/lib/main.dart` opens the local collection store and starts the Flutter app.
2. The responsive app shell navigates between Discover, Learn, Scan, Create, and Saved.
3. Discover searches the bundled color catalog and opens detailed encyclopedia entries.
4. Scan samples the camera preview when permission and a supported camera format are available, then uses a local nearest-color match to link to the encyclopedia.
5. Create generates harmonies or mixes two colors; palettes can be saved to the local collection.
6. Learn loads bundled Markdown guides and curated art references. Saved items and compressed user-selected images are stored with on-device preferences.
7. Voice questions are matched against the local color catalog; speech recognition and spoken output depend on platform support.

## Technology

| Area | Technology |
|---|---|
| Framework and language | Flutter, Dart |
| UI | Material 3 |
| Local persistence | `shared_preferences` |
| Camera and image selection | `camera`, `image_picker`, `image` |
| Learning content | Bundled Markdown with `flutter_markdown_plus` |
| Voice | `speech_to_text`, `flutter_tts` |
| Tests | `flutter_test` |

## Run Locally

From PowerShell:

```powershell
Set-Location Source-Code
flutter pub get
flutter run
```

To run in Chrome:

```powershell
Set-Location Source-Code
flutter run -d chrome
```

Run checks from `Source-Code/`:

```powershell
flutter analyze
flutter test
```

The Android release APK is generated at `Source-Code/build/app/outputs/flutter-apk/app-release.apk`. Use a compatible JDK/Android Gradle Plugin/Lint setup for `flutter build apk --release`. On the current JDK 17 setup, two third-party Android lint tasks crash inside lint analysis; the verified APK was assembled with those dependency lint tasks excluded.

## Limitations

- The color encyclopedia is a curated reference catalog, not a generative AI service. Camera matches use a simple local RGB-distance comparison and may vary with lighting and camera support.
- Speech recognition and text-to-speech rely on platform services and may be unavailable on some devices or browsers.
- Collections do not sync across devices. The image collection is limited to eight compressed images, with a maximum of 180 KiB per image.
- Art references are educational text descriptions; the app does not bundle reproductions of the artworks.
- No authentication or cloud account service is connected.

## Project Structure

```text
.
├── Source-Code/       # Flutter application, tests, and generated builds
├── assets/            # App icon and other shared assets
├── docs/              # Product and feature specifications
├── setup/             # Project setup and workflow resources
├── CHANGELOG.md       # Commit progression history
└── README.md          # Project overview
```

See [`CHANGELOG.md`](CHANGELOG.md) for the project progression history.
