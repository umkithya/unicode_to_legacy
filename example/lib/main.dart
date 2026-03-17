import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:unicode_to_legacy/khmer_normalize.dart';
import 'package:unicode_to_legacy/unicode_to_legacy.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const KhmerConverterScreen(),
    );
  }
}

/*class KhmerConverterWidget extends StatefulWidget {
  const KhmerConverterWidget({super.key});

  @override
  State<KhmerConverterWidget> createState() => _KhmerConverterWidgetState();
}

class _KhmerConverterWidgetState extends State<KhmerConverterWidget> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _outputController = TextEditingController();
  String _selectedFont = 'lmnf1';

  @override
  void initState() {
    super.initState();
    _inputController.addListener(_convertText);
  }

  void _convertText() {
    String inputText = _inputController.text;
    String convertedText = KhmerUnicodeConverter.unicodeToLimon(inputText);
    _outputController.text = convertedText;
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _outputController.text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard!'), duration: Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Khmer Unicode to Limon Converter'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input field
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Khmer Unicode Input:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _inputController,
                      decoration: const InputDecoration(
                        hintText: 'សូមបញ្ចូលអក្សរខ្មែរ...',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 4,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Font selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Select Limon Font:', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    DropdownButton<String>(
                      value: _selectedFont,
                      isExpanded: true,
                      items:
                          KhmerUnicodeConverter.getAvailableFonts()
                              .map(
                                (font) =>
                                    DropdownMenuItem(value: font, child: Text(font.toUpperCase())),
                              )
                              .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedFont = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Output field
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Limon Output:', style: TextStyle(fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: _copyToClipboard,
                          tooltip: 'Copy to clipboard',
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _outputController,
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                      maxLines: 4,
                      readOnly: true,
                      style: TextStyle(fontSize: 16, fontFamily: _selectedFont),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Preview section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Preview ($_selectedFont):',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _outputController.text.isEmpty
                            ? 'Preview will appear here...'
                            : _outputController.text,
                        style: TextStyle(fontSize: 18, fontFamily: _selectedFont),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }
}*/

class KhmerConverterScreen extends StatefulWidget {
  const KhmerConverterScreen({super.key});

  @override
  State<KhmerConverterScreen> createState() => _KhmerConverterScreenState();
}

class _KhmerConverterScreenState extends State<KhmerConverterScreen> with TickerProviderStateMixin {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _outputController = TextEditingController();

  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;

  final String _selectedFont = 'lmnf1';
  bool _showFontDownload = false;
  bool _limonFontsLoaded = false;
  String _buttonText = 'ចម្លង';

  @override
  void initState() {
    super.initState();
    _inputController.addListener(_convertText);

    // Animation setup (equivalent to lottie animation)
    _animationController = AnimationController(duration: const Duration(seconds: 2), vsync: this)
      ..repeat();

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.linear));
  }

  void _convertText() {
    String inputText = _inputController.text;

    // Step 1: Normalize (equivalent to khnormal)
    String normalized = khnormal(inputText, "km");

    // Update input field with normalized text
    if (normalized != inputText) {
      _inputController.value = TextEditingValue(
        text: normalized,
        selection: TextSelection.collapsed(offset: normalized.length),
      );
    }

    // Step 2: Convert to Limon (equivalent to convert/limon function)
    String converted = limon(normalized);

    setState(() {
      _outputController.text = converted;
    });
  }

  void _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: _outputController.text));

    setState(() {
      _buttonText = '✅ បានចម្លងរួចរាល់';
    });

    // Reset button text after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _buttonText = 'ចម្លង';
        });
      }
    });
  }

  void _loadLimonFonts() {
    if (_limonFontsLoaded) return;

    // In Flutter, fonts are loaded through pubspec.yaml
    // This method would handle any dynamic font loading if needed
    setState(() {
      _limonFontsLoaded = true;
    });
  }

  void _showFontDownloadDialog() {
    _loadLimonFonts();
    setState(() {
      _showFontDownload = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 512),
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),

                  // Logo/Animation section
                  Center(
                    child: AnimatedBuilder(
                      animation: _rotationAnimation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _rotationAnimation.value * 2 * 3.14159,
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.blue.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.translate, size: 40, color: Colors.blue.shade700),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Title
                  const Text(
                    'Khmer Unicode to Limon Converter',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff333333),
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Designed for CapCut',
                    style: TextStyle(fontSize: 16, color: Color(0xff666666)),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 32),

                  // Input section
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Unicode Khmer Input',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff333333),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            //id: 'text-input', // equivalent to HTML id
                            controller: _inputController,
                            decoration: InputDecoration(
                              hintText: 'Type Khmer text here...',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.all(16),
                            ),
                            style: const TextStyle(fontSize: 16, fontFamily: 'Noto Serif Khmer'),
                            maxLines: 4,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Output section
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Limon Output',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff333333),
                                ),
                              ),
                              ElevatedButton(
                                //id: 'button-copy', // equivalent to HTML id
                                onPressed: _copyToClipboard,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(_buttonText),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            //id: 'text-output', // equivalent to HTML id
                            controller: _outputController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.all(16),
                            ),
                            style: const TextStyle(fontSize: 16),
                            maxLines: 4,
                            readOnly: true,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Preview section
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Preview',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff333333),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xfff8f9fa),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: TextField(
                              //id: 'preview', // equivalent to HTML id
                              controller: _outputController,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              style: TextStyle(
                                fontSize: 32,
                                fontFamily: _selectedFont,
                                color: const Color(0xff333333),
                                fontWeight: FontWeight.normal,
                              ),
                              maxLines: null,
                              readOnly: true,
                            ),
                          ),
                          
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Download fonts button
                  Center(
                    child: ElevatedButton(
                      //id: 'download-trigger', // equivalent to HTML id
                      onPressed: _showFontDownloadDialog,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Download Fonts'),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    _outputController.dispose();
    _animationController.dispose();
    super.dispose();
  }
}
