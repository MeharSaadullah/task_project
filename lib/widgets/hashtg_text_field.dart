import 'package:flutter/material.dart';
import '../utils/text_utils.dart';

class HashtagTextField extends StatefulWidget {
  final TextEditingController controller;
  final TextEditingController hashtagsController;
  final String hint;

  const HashtagTextField({
    super.key,
    required this.controller,
    required this.hashtagsController,
    this.hint = '',
  });

  @override
  State<HashtagTextField> createState() => _HashtagTextFieldState();
}

class _HashtagTextFieldState extends State<HashtagTextField> {
  final _focusNode = FocusNode();
  bool _hashtagsFieldHasFocus = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onPhraseChanged);
    widget.hashtagsController.addListener(_onHashtagsChanged);
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onPhraseChanged);
    widget.hashtagsController.removeListener(_onHashtagsChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _onPhraseChanged() {
   
    if (_hashtagsFieldHasFocus) return;
    final tags = extractHashtags(widget.controller.text);
    final joined = joinHashtags(tags);

    if (widget.hashtagsController.text != joined) {
      widget.hashtagsController.text = joined;
    }
    setState(() {}); 
  }

  void _onHashtagsChanged() {
  
  }

  @override
  Widget build(BuildContext context) {
    final phraseStyle = const TextStyle(fontSize: 16);
    final hashtagStyle = const TextStyle(fontSize: 16, color: Colors.blue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
  
        Stack(
          children: [

            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                child: RichText(
                  text: TextSpan(
                    children: buildHighlightedSpans(
                      widget.controller.text,
                      phraseStyle,
                      hashtagStyle,
                    ),
                  ),
                ),
              ),
            ),
     
            TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              maxLines: null,
              decoration: InputDecoration(
                hintText: widget.hint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: widget.hashtagsController,
          onTap: () {
            _hashtagsFieldHasFocus = true;
          },
          onEditingComplete: () {
           
            _hashtagsFieldHasFocus = false;
            FocusScope.of(context).unfocus();
          },
          decoration: InputDecoration(
            hintText: 'Hashtags (auto-filled)',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }
}
