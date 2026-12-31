# Colora

![Colora app icon](assets/icon.png)

Colora is a Flutter prototype for exploring color and supporting creative work. The project direction centers on a World Color Encyclopedia, camera-assisted color discovery, and practical palette tools.

| App details | Value |
|---|---|
| **App name** | Colora |
| **App ID** | `247` |
| **Platform** | Android and web (Flutter) |
| **Status** | Prototype; several color features are documented but not implemented yet |
| **Android application ID** | `com.example.rainwater_calculator` (current technical package ID) |

> App ID `247` is the product identifier requested for this project. It is distinct from Android's package-style application ID.

## End Users

Colora is intended for:
- Artists, illustrators, designers, and crafters looking for color references and palette inspiration.
- Students and educators learning about color, art styles, and cultural context.
- Hobbyists who want to identify, compare, mix, and save colors for creative projects.

## App Features

### Present in the current prototype
- Colora branding, a custom launcher icon, and Material 3 light/dark themes.
- Home, calculator, history, and guide navigation destinations; the calculator, history, and guide are currently scaffold screens.
- An Account destination with login and registration form interfaces.
- Client-side required-field, email-format, password-length, and password-match validation.
- Login and registration are UI-only: no authentication service is connected, and credentials are not sent or stored.

### Product features documented for future implementation
- A searchable World Color Encyclopedia with color origins, histories, meanings, and artistic uses.
- A camera color scanner connected to matching encyclopedia entries.
- Color combination generation and a digital color mixer.
- A daily featured color and a voice assistant for color questions.
- Personal collections for saved colors, artworks, palettes, and discovered art styles.

Feature specifications are in [`docs/`](docs/), including the [World Color Encyclopedia](docs/29-world-color-encyclopedia.md), [camera color picker](docs/28-live-camera-color-picker.md), [palette generator](docs/31-color-combinations-for-art.md), and [digital color mixer](docs/33-digital-color-mixer.md).

## Technical Flow

### Current application flow
1. `Source-Code/lib/main.dart` starts the Flutter app.
2. The app builds a Material 3 shell with system-aware light and dark themes.
3. A bottom navigation bar switches between the Home, Calculate, History, Guide, and Account destinations.
4. Account actions open separate login and registration forms.
5. The forms validate input locally. A valid submission displays a message that authentication is not connected; it does not create an account or sign a user in.

### Planned color-discovery flow
1. The user searches the encyclopedia or scans a color with the camera.
2. The app presents a likely named-color match and its color values.
3. The user opens the related entry to explore its history, meaning, origin, and artistic uses.
4. The user can compare shades, generate or mix palettes, and save references locally.

The planned flow describes product direction; these color-discovery capabilities are not yet implemented in the Flutter screens.

## Technology

| Area | Technology |
|---|---|
| Framework and language | Flutter, Dart |
| UI | Material 3 |
| Theme | Light and dark themes in `Source-Code/lib/theme/app_theme.dart` |
| Forms | Flutter form fields and client-side validators |
| Tests | `flutter_test` widget tests |
| Launcher icon | `assets/icon.png`, with Android and web icon variants |

## Run Locally

Install the Flutter SDK and Android tooling, then run:

```powershell
Set-Location Source-Code
flutter pub get
flutter run
```

Run checks from `Source-Code/`:

```powershell
flutter analyze
flutter test
```

## Project Structure

```text
.
├── Source-Code/       # Flutter application, screens, theme, and tests
├── assets/            # App icon and screenshots
├── docs/              # Product and feature specifications
├── apk/               # Release artifact instructions
├── setup/             # Project setup and workflow resources
├── CHANGELOG.md       # Commit progression history
└── README.md          # Project overview
```

## Current Limitations

- The color encyclopedia, scanner, palette tools, voice assistant, and collection features are product specifications, not working app screens yet.
- Login and registration have no authentication backend.
- The Android package ID remains `com.example.rainwater_calculator`; change it separately before publishing under a production application ID.
- No release APK or app bundle is included in this repository state.

See [`CHANGELOG.md`](CHANGELOG.md) for the project progression history.
