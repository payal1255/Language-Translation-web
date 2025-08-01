
import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Translator',
      debugShowCheckedModeBanner: false,
      home: LanguageTranslator(),
    );
  }
}

class LanguageTranslator extends StatefulWidget {
  const LanguageTranslator({super.key});

  @override
  State<LanguageTranslator> createState() => _LanguageTranslatorState();
}

class _LanguageTranslatorState extends State<LanguageTranslator> {
  final translator = GoogleTranslator();
  final TextEditingController textController = TextEditingController();
  String translatedText = '';

  final Map<String, String> languageMap = {
    'English': 'en',
    'Hindi': 'hi',
    'Marathi': 'mr',
  };

  String fromLanguage = 'English';
  String toLanguage = 'Hindi';

  Future<void> translateText() async {
    final from = languageMap[fromLanguage]!;
    final to = languageMap[toLanguage]!;

    if (textController.text.trim().isEmpty) {
      setState(() {
        translatedText = '⚠️ Please enter some text.';
      });
      return;
    }

    if (from == to) {
      setState(() {
        translatedText = '⚠️ Please choose different languages.';
      });
      return;
    }

    try {
      final translation = await translator.translate(
        textController.text.trim(),
        from: from,
        to: to,
      );
      setState(() {
        translatedText = translation.text;
      });
    } catch (e) {
      setState(() {
        translatedText = '❌ Translation failed. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF6F6),
      appBar: AppBar(
        title: const Text(
          'Language Translator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF3AAFA9),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Language dropdowns
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("From", style: TextStyle(fontWeight: FontWeight.w600)),
                              DropdownButton<String>(
                                isExpanded: true,
                                value: fromLanguage,
                                items: languageMap.keys.map((String lang) {
                                  return DropdownMenuItem<String>(
                                    value: lang,
                                    child: Text(lang),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    fromLanguage = value!;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("To", style: TextStyle(fontWeight: FontWeight.w600)),
                              DropdownButton<String>(
                                isExpanded: true,
                                value: toLanguage,
                                items: languageMap.keys.map((String lang) {
                                  return DropdownMenuItem<String>(
                                    value: lang,
                                    child: Text(lang),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    toLanguage = value!;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Input box
                    TextField(
                      controller: textController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Enter text to translate...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Translate button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: translateText,
                        icon: const Icon(Icons.translate),
                        label: const Text('Translate'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 214, 215, 215),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          textStyle: const TextStyle(fontSize: 21),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Output box
                    if (translatedText.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 230, 235, 234),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          translatedText,
                          style: const TextStyle(fontSize: 18),
                          textAlign: TextAlign.left,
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
}






