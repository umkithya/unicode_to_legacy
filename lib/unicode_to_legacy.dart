class KhmerUnicodeConverter {
  // Complete and accurate Limon replacement mappings from the JavaScript source
  static final List<List<dynamic>> _limonReplacers = [
    // Numbers
    [0x30, "០"], [0x31, "១"], [0x32, "២"], [0x33, "៣"], [0x34, "៤"],
    [0x35, "៥"], [0x36, "៦"], [0x37, "៧"], [0x38, "៨"], [0x39, "៩"],

    // Basic consonants and vowels - EXACT mapping from JS source
    [0x2b, "៎"], [0x2c, "\u17D2ប"], [0x3c, "\u17D2ព"], [0x41, "ៅ"],
    [0x42, "ព"], [0x43, "ជ"], [0x44, "ឌ"], [0x45, "ែ"], [0x46, "ធ"],
    [0x47, "អ"], [0x49, "ី"], [0x4a, "\u17D2ញ"], [0x4b, "គ"], [0x4d, "ំ"],
    [0x4e, "ណ"], [0x4f, "ឿ"], [0x50, "ភ"], [0x51, "ឈ"], [0x52, "\u17D2រ"],
    [0x54, "ទ"], [0x55, "ូ"], [0x56, "\u17D2វ"], [0x57, "ឺ"], [0x58, "ឃ"],
    [0x59, "ួ"], [0x5a, "ឍ"], [0x5f, "៍"], [0x61, "ា"], [0x62, "ប"],
    [0x63, "ច"], [0x64, "ដ"], [0x65, "េ"], [0x66, "ថ"], [0x67, "ង"],
    [0x68, "ហ"], [0x69, "ិ"], [0x6a, "ញ"], [0x6b, "ក"], [0x6c, "ល"],
    [0x6d, "ម"], [0x6e, "ន"], [0x6f, "ៀ"], [0x70, "ផ"], [0x71, "ឆ"],
    [0x72, "រ"], [0x73, "ស"], [0x74, "ត"], [0x75, "ុ"], [0x76, "វ"],
    [0x77, "ឹ"], [0x78, "ខ"], [0x79, "យ"], [0x7a, "ឋ"],

    // Extended mappings
    [0xa2, "\u17D2ជ"], [0xa7, "\u17D2ធ"], [0xa9, "\u17D2ច"],
    [0xb5, "\u17D2ម"], [0xb6, "\u17D2ង"], [0xbe, "៏"],
    [0xc4, "\u17D2ឈ"], [0xc6, "\u17D2ឍ"], [0xc7, "\u17D2ឃ"],
    [0xc9, "ឯ"], [0xd0, "\u17D2ឌ"], [0xd1, "\u17D2ណ"],
    [0xd6, "\u17D2ភ"], [0xde, "\u17D2ទ"], [0xe4, "\u17D2ឆ"],
    [0xe6, "\u17D2ឋ"], [0xe7, "\u17D2ខ"], [0xe9, "ៃ"],
    [0xf1, "\u17D2ន"], [0xf6, "\u17D2ផ"], [0xf8, "\u17D2ល"],
    [0xfc, "\u17D2យ"], [0xfe, "\u17D2ត"],

    // Multi-character combinations
    [
      [0x42, 0xa7],
      "ឰ",
    ],
    [
      [0x47, 0x61],
      "អា",
    ],
    [
      [0x2e, 0x6c, 0x2e],
      "៘",
    ],

    // Mark combinations with \u17EA
    [0xae, "\u17EA\u17D2រ"], [0xc5, "\u17EAឺ"], [0xcd, "\u17EAី"],
    [0xd3, "\u17EAឿ"], [0xd8, "\u17EA\u17D2ញ"], [0xda, "\u17EAូ"],
    [0xdc, "\u17EAួ"], [0xe5, "\u17EAឹ"], [0xed, "\u17EAិ"],
    [0xf3, "\u17EAៀ"], [0xfa, "\u17EAុ"], [0x47, "\u17a3"],

    // Special combinations
    [
      [0x42, 0x61],
      "\u17EAញ",
    ],
    [0x75, "\u17EA៉"],
    [0x75, "\u17EA៊"],
    [0xfa, "\u17EA\u17EA៊"], [0xfa, "\u17EA\u17EA៉"],

    // Limon parent mappings
    [0x21, "1"], [0x23, "3"], [0x24, "4"], [0x25, "5"],
    [0x26, "7"],
    [0x28, "9"],
    [
      [0x29, 0x61],
      "បា",
    ],
    [
      [0x29, 0x41],
      "បៅ",
    ],
    [0x2a, "8"],
    [0x2e, "។"],
    [0x3a, "៉"], [0x3d, "="], [0x3e, "."], [0x40, "2"],
    [0x48, "ះ"], [0x4c, "ឡ"], [0x53, "\u17D2ស"],
    [0x5c, "ឥ"], [0x5d, "ឧ"], [0x5e, "6"],
    [0x7b, "\u201c"], [0x7c, "ឦ"], [0x7d, "\u201d"],
    [0x2018, "៊"], [0x2019, "៌"], [0xa1, "!"],
    [0xa5, "\u17D2អ"], [0xab, "ឪ"], [0xb2, "ៗ"],
    [0xb3, "ៈ"], [0xb9, "៛"], [0xbb, "ឱ"],
    [0xbd, "័"], [0xc1, "\u17D2គ"], [0xd7, "ិ៍"],
    [0xdf, "\u17D2ថ"], [0xe1, "\u17D2ក"], [0xf0, "\u17D2ហ"],
    [0xf7, "+"],
    [
      [0x5d, 0x5f],
      "ឳ",
    ],
    [
      [0x5d, 0x75],
      "ឩ",
    ],
    [
      [0x42, 0xa3],
      "ឭ",
    ],
    [
      [0x62, 0xa3],
      "ឫ",
    ],
    [
      [0x42, 0xa4],
      "ឮ",
    ],
    [
      [0x62, 0xa4],
      "ឬ",
    ],

    [0xb3, "៖"], [0xbf, "\u17EAំ"],

    // Limon s1 specific
    [0x3b, "់"], [0x5b, "ឱ\u17d2យ"], [0xa6, ")"],
    [0xac, "("], [0xb0, "%"], [0xb4, "ខ\u17d2ញុំ"],
    [0xbc, "/"],
    [
      [0x5d, 0x2018],
      "ឨ",
    ],

    // Additional s1 mappings
    [0x2e, "៕"], [0x5b, "ឲ\u17d2យ"], [0xb4, "ខ\u17d2ញ\u17EAុំ"],
    [0xbb, "ឲ"], [0xfe, "\u17d2ដ"],
  ];

  // Character class constants (from the original JS)
  static const int CC_RESERVED = 0;
  static const int CC_CONSONANT = 1;
  static const int CC_CONSONANT2 = 2;
  static const int CC_CONSONANT3 = 3;
  static const int CC_ZERO_WIDTH_NJ_MARK = 4;
  static const int CC_CONSONANT_SHIFTER = 5;
  static const int CC_ROBAT = 6;
  static const int CC_COENG = 7;
  static const int CC_DEPENDENT_VOWEL = 8;
  static const int CC_SIGN_ABOVE = 9;
  static const int CC_SIGN_AFTER = 10;
  static const int CC_ZERO_WIDTH_J_MARK = 11;

  static const int CF_CLASS_MASK = 0x0000ffff;
  static const int CF_CONSONANT = 0x01000000;
  static const int CF_SPLIT_VOWEL = 0x02000000;
  static const int CF_DOTTED_CIRCLE = 0x04000000;
  static const int CF_COENG = 0x08000000;
  static const int CF_SHIFTER = 0x10000000;
  static const int CF_ABOVE_VOWEL = 0x20000000;
  static const int CF_POS_BEFORE = 0x00080000;
  static const int CF_POS_BELOW = 0x00040000;
  static const int CF_POS_ABOVE = 0x00020000;
  static const int CF_POS_AFTER = 0x00010000;

  // Character class definitions (exactly from JS)
  static const int _xx = CC_RESERVED;
  static const int _sa = CC_SIGN_ABOVE | CF_DOTTED_CIRCLE | CF_POS_ABOVE;
  static const int _sp = CC_SIGN_AFTER | CF_DOTTED_CIRCLE | CF_POS_AFTER;
  static const int _c1 = CC_CONSONANT | CF_CONSONANT;
  static const int _c2 = CC_CONSONANT2 | CF_CONSONANT;
  static const int _c3 = CC_CONSONANT3 | CF_CONSONANT;
  static const int _rb = CC_ROBAT | CF_POS_ABOVE | CF_DOTTED_CIRCLE;
  static const int _cs = CC_CONSONANT_SHIFTER | CF_DOTTED_CIRCLE | CF_SHIFTER;
  static const int _dl = CC_DEPENDENT_VOWEL | CF_POS_BEFORE | CF_DOTTED_CIRCLE;
  static const int _db = CC_DEPENDENT_VOWEL | CF_POS_BELOW | CF_DOTTED_CIRCLE;
  static const int _da = CC_DEPENDENT_VOWEL | CF_POS_ABOVE | CF_DOTTED_CIRCLE | CF_ABOVE_VOWEL;
  static const int _dr = CC_DEPENDENT_VOWEL | CF_POS_AFTER | CF_DOTTED_CIRCLE;
  static const int _co = CC_COENG | CF_COENG | CF_DOTTED_CIRCLE;
  static const int _va = _da | CF_SPLIT_VOWEL;
  static const int _vr = _dr | CF_SPLIT_VOWEL;

  // Khmer character classes (exactly from JS)
  static const List<int> _khmerCharClasses = [
    _c1, _c1, _c1, _c3, _c1, _c1, _c1, _c1, _c3, _c1, _c1, _c1, _c1, _c3, _c1, _c1, // 1780 - 178F
    _c1, _c1, _c1, _c1, _c3, _c1, _c1, _c1, _c1, _c3, _c2, _c1, _c1, _c1, _c3, _c3, // 1790 - 179F
    _c1, _c3, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, _c1, // 17A0 - 17AF
    _c1, _c1, _c1, _c1, _dr, _dr, _dr, _da, _da, _da, _da, _db, _db, _db, _va, _vr, // 17B0 - 17BF
    _vr, _dl, _dl, _dl, _vr, _vr, _sa, _sp, _sp, _cs, _cs, _sa, _rb, _sa, _sa, _sa, // 17C0 - 17CF
    _sa, _sa, _co, _sa, _xx, _xx, _xx, _xx, _xx, _xx, _xx, _xx, _xx, _sa, _xx, _xx, // 17D0 - 17DF
  ];

  // State table (exactly from JS)
  static const List<List<int>> _khmerStateTable = [
    [1, 2, 2, 2, 1, 1, 1, 6, 1, 1, 1, 2], // 0 - ground state
    [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1], // 1 - exit state
    [-1, -1, -1, -1, 3, 4, 5, 6, 16, 17, 1, -1], // 2 - Base consonant
    [-1, -1, -1, -1, -1, 4, -1, -1, 16, -1, -1, -1], // 3 - First ZWNJ
    [-1, -1, -1, -1, 15, -1, -1, 6, 16, 17, 1, 14], // 4 - First register shifter
    [-1, -1, -1, -1, -1, -1, -1, -1, 20, -1, 1, -1], // 5 - Robat
    [-1, 7, 8, 9, -1, -1, -1, -1, -1, -1, -1, -1], // 6 - First Coeng
    [-1, -1, -1, -1, 12, 13, -1, 10, 16, 17, 1, 14], // 7 - First consonant type 1
    [-1, -1, -1, -1, 12, 13, -1, -1, 16, 17, 1, 14], // 8 - First consonant type 2
    [-1, -1, -1, -1, 12, 13, -1, 10, 16, 17, 1, 14], // 9 - First consonant type 3
    [-1, 11, 11, 11, -1, -1, -1, -1, -1, -1, -1, -1], // 10 - Second Coeng
    [-1, -1, -1, -1, 15, -1, -1, -1, 16, 17, 1, 14], // 11 - Second coeng consonant
    [-1, -1, -1, -1, -1, 13, -1, -1, 16, -1, -1, -1], // 12 - Second ZWNJ
    [-1, -1, -1, -1, 15, -1, -1, -1, 16, 17, 1, 14], // 13 - Second register shifter
    [-1, -1, -1, -1, -1, -1, -1, -1, 16, -1, -1, -1], // 14 - ZWJ before vowel
    [-1, -1, -1, -1, -1, -1, -1, -1, 16, -1, -1, -1], // 15 - ZWNJ before vowel
    [-1, -1, -1, -1, -1, -1, -1, -1, -1, 17, 1, 18], // 16 - dependent vowel
    [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 18], // 17 - sign above
    [-1, -1, -1, -1, -1, -1, -1, 19, -1, -1, -1, -1], // 18 - ZWJ after vowel
    [-1, 1, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1], // 19 - Third coeng
    [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, -1], // 20 - dependent vowel after Robat
  ];

  // Constants from JS
  static const String SRAAA = '\u17b6';
  static const String SRAE = '\u17c1';
  static const String SRAOE = '\u17be';
  static const String SRAOO = '\u17c4';
  static const String SRAYA = '\u17bf';
  static const String SRAIE = '\u17c0';
  static const String SRAAU = '\u17c5';
  static const String SRAII = '\u17b8';
  static const String SRAU = '\u17bb';
  static const String TRIISAP = '\u17ca';
  static const String MUUSIKATOAN = '\u17c9';
  static const String SAMYOKSANNYA = '\u17d0';
  static const String LA = '\u17a1';
  static const String NYO = '\u1789';
  static const String BA = '\u1794';
  static const String YO = '\u1799';
  static const String SA = '\u179f';
  static const String COENG = '\u17d2';
  static const String CORO = '\u17d2\u179a';
  static const String CONYO = '\u17d2\u1789';
  static const String SRAOM = '\u17c6';
  static const String MARK = '\u17ea';
  static const String DOTCIRCLE = "";

  // SraE combining map
  static final Map<String, String> _sraEcombining = {
    SRAOE: SRAII,
    SRAYA: SRAYA,
    SRAIE: SRAIE,
    SRAOO: SRAAA,
    SRAAU: SRAAU,
  };

  /// Get character class (exactly from JS)
  static int _getCharClass(String uniChar) {
    if (uniChar.isEmpty) return 0;

    int ch = uniChar.codeUnitAt(0);
    if (ch >= 0x1780) {
      ch -= 0x1780;
      if (ch < _khmerCharClasses.length) {
        return _khmerCharClasses[ch];
      }
    }
    return 0;
  }

  /// Reorder function (simplified but accurate implementation)
  static String _reorder(String sin) {
    int cursor = 0;
    int state = 0;
    int charCount = sin.length;
    StringBuffer result = StringBuffer();

    while (cursor < charCount) {
      String reserved = "";
      String signAbove = "";
      String signAfter = "";
      String base = "";
      String robat = "";
      String shifter = "";
      String vowelBefore = "";
      String vowelBelow = "";
      String vowelAbove = "";
      String vowelAfter = "";
      bool coeng = false;
      String coeng1 = "";
      String coeng2 = "";
      bool shifterAfterCoeng = false;

      while (cursor < charCount) {
        String curChar = sin[cursor];
        int kChar = _getCharClass(curChar);
        int charClass = kChar & CF_CLASS_MASK;

        if (charClass < _khmerStateTable[state].length) {
          state = _khmerStateTable[state][charClass];
        } else {
          state = -1;
        }

        if (state < 0) break;

        // Collect variables for cluster (exactly from JS logic)
        if (kChar == _xx) {
          reserved = curChar;
        } else if (kChar == _sa) {
          signAbove = curChar;
        } else if (kChar == _sp) {
          signAfter = curChar;
        } else if (kChar == _c1 || kChar == _c2 || kChar == _c3) {
          if (coeng) {
            if (coeng1.isEmpty) {
              coeng1 = COENG + curChar;
            } else {
              coeng2 = COENG + curChar;
            }
            coeng = false;
          } else {
            base = curChar;
          }
        } else if (kChar == _rb) {
          robat = curChar;
        } else if (kChar == _cs) {
          if (coeng1.isNotEmpty) shifterAfterCoeng = true;
          shifter = curChar;
        } else if (kChar == _dl) {
          vowelBefore = curChar;
        } else if (kChar == _db) {
          vowelBelow = curChar;
        } else if (kChar == _da) {
          vowelAbove = curChar;
        } else if (kChar == _dr) {
          vowelAfter = curChar;
        } else if (kChar == _co) {
          coeng = true;
        } else if (kChar == _va) {
          vowelBefore = SRAE;
          vowelAbove = _sraEcombining[curChar] ?? "";
        } else if (kChar == _vr) {
          vowelBefore = SRAE;
          vowelAfter = _sraEcombining[curChar] ?? "";
        }

        cursor += 1;
      }

      // Apply JS logic for vowel marking
      if (coeng1.isNotEmpty && vowelBelow.isNotEmpty) {
        vowelBelow = MARK + vowelBelow;
      } else if ((base == LA || base == NYO) && vowelBelow.isNotEmpty) {
        vowelBelow = MARK + vowelBelow;
      } else if (coeng1.isNotEmpty && vowelBefore.isNotEmpty && vowelAfter.isNotEmpty) {
        vowelAfter = MARK + vowelAfter;
      }

      // Logic when cluster has coeng
      String coengBefore = "";
      if (coeng1 == CORO) {
        coengBefore = coeng1;
        coeng1 = "";
      } else if (coeng2 == CORO) {
        coengBefore = MARK + coeng2;
        coeng2 = "";
      }

      if (coeng1.isNotEmpty || coeng2.isNotEmpty) {
        if (base == NYO) {
          base = MARK + base;
          if (coeng1 == CONYO) coeng1 = MARK + coeng1;
        }
        if (coeng1.isNotEmpty && coeng2.isNotEmpty) coeng2 = MARK + coeng2;
      }

      // Shifter logic (simplified)
      if (base.isNotEmpty && shifter.isNotEmpty) {
        if (vowelAbove.isNotEmpty && base == BA && shifter == TRIISAP) {
          vowelAbove = MARK + vowelAbove;
        } else if (vowelAbove.isNotEmpty) {
          shifter = MARK + shifter;
        } else if (signAbove == SAMYOKSANNYA && shifter == MUUSIKATOAN) {
          shifter = MARK + shifter;
        } else if (signAbove.isNotEmpty && vowelAfter.isNotEmpty) {
          shifter = MARK + shifter;
        } else if (signAbove.isNotEmpty) {
          signAbove = MARK + signAbove;
        }

        if (coeng1.isNotEmpty && (vowelAbove.isNotEmpty || signAbove.isNotEmpty)) {
          shifter = MARK + shifter;
        }
        if (base == LA || base == NYO) shifter = MARK + shifter;
      }

      // Incomplete coeng
      if (coeng && coeng1.isEmpty) {
        coeng1 = COENG;
      } else if (coeng && coeng2.isEmpty) {
        coeng2 = MARK + COENG;
      }

      // Render DOTCIRCLE for standalone signs
      if (base.isEmpty &&
          (vowelBefore.isNotEmpty ||
              coengBefore.isNotEmpty ||
              robat.isNotEmpty ||
              shifter.isNotEmpty ||
              coeng1.isNotEmpty ||
              coeng2.isNotEmpty ||
              vowelAfter.isNotEmpty ||
              vowelBelow.isNotEmpty ||
              vowelAbove.isNotEmpty ||
              signAbove.isNotEmpty ||
              signAfter.isNotEmpty)) {
        base = DOTCIRCLE;
      }

      // Place of shifter
      String shifter1 = "";
      String shifter2 = "";

      if (shifterAfterCoeng) {
        shifter2 = shifter;
      } else {
        shifter1 = shifter;
      }

      bool specialCaseBA = false;
      if (base == BA &&
          (vowelAfter == SRAAA ||
              vowelAfter == SRAAU ||
              vowelAfter == MARK + SRAAA ||
              vowelAfter == MARK + SRAAU)) {
        vowelAfter = vowelAfter[vowelAfter.length - 1];
        specialCaseBA = true;
        if (coeng1.isNotEmpty && [BA, YO, SA].contains(coeng1[coeng1.length - 1])) {
          specialCaseBA = false;
        }
      }

      // Cluster formation (exactly from JS)
      String cluster;
      if (specialCaseBA) {
        cluster =
            vowelBefore +
            coengBefore +
            base +
            vowelAfter +
            robat +
            shifter1 +
            coeng1 +
            coeng2 +
            shifter2 +
            vowelBelow +
            vowelAbove +
            signAbove +
            signAfter;
      } else {
        cluster =
            vowelBefore +
            coengBefore +
            base +
            robat +
            shifter1 +
            coeng1 +
            coeng2 +
            shifter2 +
            vowelBelow +
            vowelAbove +
            vowelAfter +
            signAbove +
            signAfter;
      }

      result.write(cluster + reserved);
      state = 0;
    }

    return result.toString();
  }

  /// Main limon function (exactly matching JS implementation)
  static String limon(String text) {
    if (text.isEmpty) return text;

    // Step 1: Reorder
    text = _reorder(text);

    // Step 2: Handle special vowel combinations (exactly from JS)
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17ca\u17b7'), 'ui');
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17ca\u17b8'), 'uI');
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17ca\u17b9'), 'uw');
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17ca\u17ba'), 'uW');

    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17c9\u17b7'), 'ui');
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17c9\u17b8'), 'uI');
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17c9\u17b9'), 'uw');
    text = text.replaceAll(RegExp(r'[\u1780-\u17ff]\u17c9\u17ba'), 'uW');

    // Step 3: Build replacement maps, sorted by key length descending
    // to ensure longer matches are preferred (e.g., "បា" before "ប")
    List<MapEntry<String, String>> coengReplacements = [];
    List<MapEntry<String, String>> nonCoengReplacements = [];

    for (var replacer in _limonReplacers) {
      String replacement =
          replacer[0] is List
              ? String.fromCharCodes(List<int>.from(replacer[0]))
              : String.fromCharCode(replacer[0]);
      String replacerText = replacer[1];

      if (replacerText.contains('\u17d2')) {
        coengReplacements.add(MapEntry(replacerText, replacement));
      } else {
        nonCoengReplacements.add(MapEntry(replacerText, replacement));
      }
    }

    // Sort both lists by key length descending (longer matches first)
    coengReplacements.sort((a, b) => b.key.length.compareTo(a.key.length));
    nonCoengReplacements.sort((a, b) => b.key.length.compareTo(a.key.length));

    // Apply coeng replacements first using single-pass approach
    text = _singlePassReplace(text, coengReplacements);

    // Step 4: Apply non-coeng replacements using single-pass approach
    text = _singlePassReplace(text, nonCoengReplacements);

    // Step 5: Clean up marks (exactly from JS)
    text = text.replaceAll('\u17ea', '');

    return text;
  }

  /// Single-pass replacement to prevent cascading replacements.
  /// Scans left-to-right, tries longest match first at each position.
  static String _singlePassReplace(
      String text, List<MapEntry<String, String>> replacements) {
    if (replacements.isEmpty || text.isEmpty) return text;

    StringBuffer result = StringBuffer();
    int i = 0;

    while (i < text.length) {
      bool matched = false;
      for (var entry in replacements) {
        String key = entry.key;
        if (i + key.length <= text.length &&
            text.substring(i, i + key.length) == key) {
          result.write(entry.value);
          i += key.length;
          matched = true;
          break;
        }
      }
      if (!matched) {
        result.writeCharCode(text.codeUnitAt(i));
        i++;
      }
    }

    return result.toString();
  }
}

/// Convenience function matching JavaScript API
String limon(String text) {
  return KhmerUnicodeConverter.limon(text);
}


