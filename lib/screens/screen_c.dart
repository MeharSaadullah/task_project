import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_project/widgets/hashtg_text_field.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  final _phraseController = TextEditingController();
  final _hashtagsController = TextEditingController();

  @override
  void dispose() {
    _phraseController.dispose();
    _hashtagsController.dispose();
    super.dispose();
  }

  void _submit() {
    final result = {
      'phrase': _phraseController.text,
      'hashtags': _hashtagsController.text,
    };

    context.pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen C')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Phrase', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            HashtagTextField(
              controller: _phraseController,
              hashtagsController: _hashtagsController,
              hint: 'Type phrase with #hashtags',
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _submit, child: const Text('Submit')),
          ],
        ),
      ),
    );
  }
}
