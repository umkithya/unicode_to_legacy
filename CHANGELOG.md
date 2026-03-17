## 1.0.1

* Fix Unicode to Limon conversion for multi-character mappings (e.g., "បា" → ")a")
* Fix cascading replacement bug where already-converted characters were re-matched
* Fix compound vowel normalization using incorrect raw string Unicode escapes

## 1.0.0

* Initial release
* Convert Khmer Unicode text to Limon legacy font encoding
* Khmer text normalization support
* 21 bundled Limon font families (F, R, S series + TACTENG)
