import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

/// Builds a consistent [MarkdownStyleSheet] matching the app's legal theme.
MarkdownStyleSheet buildLawMarkdownStyleSheet(
  ColorScheme colorScheme, {
  double paragraphHeight = 1.5,
  double h1Size = 20,
  double h2Size = 18,
  double h3Size = 16,
  bool includeCodeStyle = false,
}) {
  return MarkdownStyleSheet(
    p: TextStyle(
      color: colorScheme.onSurface,
      height: paragraphHeight,
      fontSize: 14,
    ),
    strong: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold),
    em: TextStyle(color: colorScheme.secondary, fontStyle: FontStyle.italic),
    h1: TextStyle(
      color: colorScheme.primary,
      fontSize: h1Size,
      fontWeight: FontWeight.bold,
    ),
    h2: TextStyle(
      color: colorScheme.primary,
      fontSize: h2Size,
      fontWeight: FontWeight.bold,
    ),
    h3: TextStyle(
      color: colorScheme.primary,
      fontSize: h3Size,
      fontWeight: FontWeight.bold,
    ),
    listBullet: TextStyle(color: colorScheme.secondary),
    blockquote: TextStyle(
      color: colorScheme.onSurface.withValues(alpha: 0.8),
      fontStyle: FontStyle.italic,
    ),
    blockquoteDecoration: BoxDecoration(
      border: Border(left: BorderSide(color: colorScheme.secondary, width: 3)),
      color: colorScheme.secondary.withValues(alpha: 0.1),
    ),
    code: includeCodeStyle
        ? TextStyle(
            backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
            color: colorScheme.primary,
            fontSize: 13,
          )
        : null,
  );
}
