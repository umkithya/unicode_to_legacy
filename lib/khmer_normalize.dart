enum Cats {
  other(0),
  base(1),
  robat(2),
  coeng(3),
  zfCoeng(4),
  shift(5),
  z(6),
  vPre(7),
  vB(8),
  vA(9),
  vPost(10),
  mS(11),
  mF(12);

  const Cats(this.value);
  final int value;
}

class KhmerNormalizer {
  // Character categories mapping (1780-17DD)
  static final List<Cats> _categories = [
    // 1780-17A2 (35 Base characters)
    ...List.filled(35, Cats.base),
    // 17A3-17A4 (2 Other)
    ...List.filled(2, Cats.other),
    // 17A5-17B3 (15 Base)
    ...List.filled(15, Cats.base),
    // 17B4-17B5 (2 Other)
    ...List.filled(2, Cats.other),
    // 17B6
    Cats.vPost,
    // 17B7-17BA (4 VA)
    ...List.filled(4, Cats.vA),
    // 17BB-17BD (3 VB)
    ...List.filled(3, Cats.vB),
    // 17BE-17C5 (8 VPre)
    ...List.filled(8, Cats.vPre),
    // 17C6
    Cats.mS,
    // 17C7-17C8 (2 MF)
    ...List.filled(2, Cats.mF),
    // 17C9-17CA (2 Shift)
    ...List.filled(2, Cats.shift),
    // 17CB
    Cats.mS,
    // 17CC
    Cats.robat,
    // 17CD-17D1 (5 MS)
    ...List.filled(5, Cats.mS),
    // 17D2
    Cats.coeng,
    // 17D3
    Cats.mS,
    // 17D4-17DC (9 Other)
    ...List.filled(9, Cats.other),
    // 17DD
    Cats.mS,
  ];

  /// Returns the Khmer character category for a single character
  static Cats _charcat(String c) {
    if (c.isEmpty) return Cats.other;

    int codeUnit = c.codeUnitAt(0);

    if (codeUnit >= 0x1780 && codeUnit <= 0x17DD) {
      return _categories[codeUnit - 0x1780];
    } else if (codeUnit == 0x200C) {
      return Cats.z;
    } else if (codeUnit == 0x200D) {
      return Cats.zfCoeng;
    }

    return Cats.other;
  }

  /// Returns Khmer normalized string
  static String normalize(String txt, [String lang = "km"]) {
    if (txt.isEmpty) return txt;

    // Mark final coengs in Middle Khmer
    if (lang == "xhm") {
      txt = txt.replaceAll(RegExp(r'([\u17B7-\u17C5]\u17D2)'), r'$1\u200D');
    }

    // Categorise every character in the string
    List<String> chars = txt.split('');
    List<Cats> charcats = chars.map((c) => _charcat(c)).toList();

    // Recategorise base or ZWJ -> coeng after coeng char
    for (int i = 1; i < charcats.length; i++) {
      if ((chars[i - 1] == '\u17D2' || chars[i - 1] == '\u200D') &&
          (charcats[i] == Cats.base || charcats[i] == Cats.zfCoeng)) {
        charcats[i] = Cats.coeng;
      }
    }

    // Find subranges of base+non other and sort components in the subrange
    int i = 0;
    List<String> res = [];

    while (i < charcats.length) {
      Cats c = charcats[i];
      if (c != Cats.base) {
        res.add(chars[i]);
        i += 1;
        continue;
      }

      // Scan for end of syllable
      int j = i + 1;
      while (j < charcats.length && charcats[j].value > Cats.base.value) {
        j += 1;
      }

      // Sort syllable based on character categories
      List<int> indices = List.generate(j - i, (index) => index + i);
      indices.sort((a, b) {
        int catDiff = charcats[a].value.compareTo(charcats[b].value);
        return catDiff != 0 ? catDiff : a.compareTo(b);
      });

      String replaces = indices.map((n) => chars[n]).join('');

      // Apply normalization rules
      replaces = _applyNormalizationRules(replaces);

      res.add(replaces);
      i = j;
    }

    return res.join('');
  }

  static String _applyNormalizationRules(String text) {
    // Remove multiple invisible chars
    text = text.replaceAll(
      RegExp(r'([\u200C\u200D]\u17D2?|\u17D2\u200D)[\u17D2\u200C\u200D]+'),
      r'$1',
    );

    // Map compound vowel sequences
    text = text.replaceAllMapped(RegExp('\u17C1([\u17BB-\u17BD]?)\u17B8'), (m) => '\u17BE${m[1]}');
    text = text.replaceAllMapped(RegExp('\u17C1([\u17BB-\u17BD]?)\u17B6'), (m) => '\u17C4${m[1]}');

    text = text.replaceAll(RegExp(r'(\u17BE)(\u17BB)'), r'$2$1');

    // Additional normalization rules would go here
    // (simplified version of the complex regex patterns from the original)

    text = text.replaceAll(RegExp(r'(\u17D2\u179A)(\u17D2[\u1780-\u17B3])'), r'$2$1');
    text = text.replaceAllMapped(RegExp('\u17D2\u178A'), (m) => '\u17D2\u178F');

    return text;
  }
}

/// Convenience function to match JavaScript API
String khnormal(String txt, [String lang = "km"]) {
  return KhmerNormalizer.normalize(txt, lang);
}
