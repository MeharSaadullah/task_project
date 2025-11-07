import 'package:flutter/material.dart';
import '../utils/text_utils.dart';

class HighlightedText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextStyle? hashtagStyle;

  const HighlightedText({
    super.key,
    required this.text,
    this.style,
    this.hashtagStyle,
  });

  @override
  Widget build(BuildContext context) {
    final normal = style ?? const TextStyle(fontSize: 16, color: Colors.black);
    final tag =
        hashtagStyle ?? const TextStyle(fontSize: 16, color: Colors.blue);
    return RichText(
      text: TextSpan(children: buildHighlightedSpans(text, normal, tag)),
    );
  }
}
