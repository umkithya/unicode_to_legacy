# unicode_to_legacy

A Flutter/Dart package that converts **Khmer Unicode text to Limon legacy font encoding**. Useful for applications that need to render Khmer script using older Limon fonts (e.g., CapCut, legacy document systems).

## Features

- Convert Khmer Unicode text to Limon legacy encoding
- Normalize Khmer Unicode text (proper character ordering and combining marks)
- 21 bundled Limon font families (F, R, S series + TACTENG)
- Pure Dart implementation with zero external dependencies
- Supports both modern Khmer and Middle Khmer variants

## Getting Started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  unicode_to_legacy:
    git:
      url: https://github.com/umkithya/unicode_to_legacy
```

Then register the fonts you need in your app's `pubspec.yaml`:

```yaml
flutter:
  fonts:
    - family: lmnf1
      fonts:
        - asset: packages/unicode_to_legacy/assets/font/lmnf1.ttf
```

## Usage

```dart
import 'package:unicode_to_legacy/unicode_to_legacy.dart';
import 'package:unicode_to_legacy/khmer_normalize.dart';

// Normalize the Khmer text first
String normalized = khnormal('សួស្តី', 'km');

// Convert to Limon legacy encoding
String legacy = limon(normalized);

// Display with a Limon font
Text(
  legacy,
  style: TextStyle(fontFamily: 'lmnf1'),
);
```

You can also use the class-based API:

```dart
String normalized = KhmerNormalizer.normalize('សួស្តី');
String legacy = KhmerUnicodeConverter.limon(normalized);
```

## Available Fonts

| Series | Fonts |
|--------|-------|
| Limon F | lmnf1 - lmnf8 |
| Limon R | lmnr1 - lmnr5 |
| Limon S | lmns1 - lmns7 |
| Other | TACTENG |

## License

BSD 3-Clause License - see [LICENSE](LICENSE) for details.
