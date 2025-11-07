import 'package:flutter/painting.dart';

final RegExp hashtagRegex = RegExp(r'#[A-Za-z0-9_]+');

List<String> extractHashtags(String text) {
  return hashtagRegex.allMatches(text).map((m) => m.group(0)!).toSet().toList();
}

List<InlineSpan> buildHighlightedSpans(
  String text,
  TextStyle normalStyle,
  TextStyle hashtagStyle,
) {
  final matches = hashtagRegex.allMatches(text).toList();
  if (matches.isEmpty) return [TextSpan(text: text, style: normalStyle)];

  final spans = <InlineSpan>[];
  int current = 0;
  for (final m in matches) {
    if (m.start > current) {
      spans.add(
        TextSpan(text: text.substring(current, m.start), style: normalStyle),
      );
    }
    spans.add(TextSpan(text: m.group(0), style: hashtagStyle));
    current = m.end;
  }
  if (current < text.length) {
    spans.add(TextSpan(text: text.substring(current), style: normalStyle));
  }
  return spans;
}

String joinHashtags(List<String> list) {
  return list.join(' ');
}
