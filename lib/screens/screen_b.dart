import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/highlighted_text.dart';

class ScreenB extends StatefulWidget {
  const ScreenB({super.key});

  @override
  State<ScreenB> createState() => _ScreenBState();
}

class _ScreenBState extends State<ScreenB> {
  String phrase = '';
  String hashtags = '';

  Future<void> _openScreenC() async {
    final result = await context.pushNamed('screenC');
    if (result is Map) {
      setState(() {
        phrase = result['phrase'] ?? '';
        hashtags = result['hashtags'] ?? '';
      });
    }
  }

  void _done() {
    context.goNamed('screenA', extra: {'showCongrats': true});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen B')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: _openScreenC,
              child: const Text('Open Screen C'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Paragraph 1 — Phrase:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: phrase.isEmpty
                  ? const Text('(no phrase yet)')
                  : HighlightedText(text: phrase),
            ),
            const SizedBox(height: 16),
            const Text(
              'Paragraph 2 — Hashtags:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: hashtags.isEmpty
                  ? const Text('(no hashtags yet)')
                  : HighlightedText(text: hashtags),
            ),
            const Spacer(),
            if (phrase.isNotEmpty && hashtags.isNotEmpty)
              ElevatedButton(onPressed: _done, child: const Text('Done')),
          ],
        ),
      ),
    );
  }
}
