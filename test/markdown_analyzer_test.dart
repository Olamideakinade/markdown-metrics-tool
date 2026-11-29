import 'package:flutter_test/flutter_test.dart';
import 'package:markdown_metrics_tool/engine/markdown_parser.dart';

void main() {
  group('MarkdownAnalyzer Tests', () {
    test('Empty content returns zero metrics', () {
      final metrics = MarkdownAnalyzer.analyze('');
      expect(metrics.wordCount, 0);
      expect(metrics.characterCount, 0);
      expect(metrics.lineCount, 1);
      expect(metrics.headingCount, 0);
    });

    test('Correctly computes basic word and heading counts', () {
      const markdown = '# Header 1\n\nThis is a test paragraph with five words.';
      final metrics = MarkdownAnalyzer.analyze(markdown);

      expect(metrics.headingCount, 1);
      expect(metrics.headingDistribution[1], 1);
      expect(metrics.wordCount, 9);
      expect(metrics.paragraphCount, 1);
    });

    test('Correctly counts code blocks and links', () {
      const markdown = 'Check [Google](https://google.com)\n\n```dart\nprint("hello");\n```';
      final metrics = MarkdownAnalyzer.analyze(markdown);

      expect(metrics.linkCount, 1);
      expect(metrics.codeBlockCount, 1);
    });
  });
}
