class DocumentMetrics {
  final int wordCount;
  final int characterCount;
  final int lineCount;
  final int paragraphCount;
  final int headingCount;
  final int codeBlockCount;
  final int linkCount;
  final Map<int, int> headingDistribution;
  final double estimatedReadingTimeMinutes;

  const DocumentMetrics({
    required this.wordCount,
    required this.characterCount,
    required this.lineCount,
    required this.paragraphCount,
    required this.headingCount,
    required this.codeBlockCount,
    required this.linkCount,
    required this.headingDistribution,
    required this.estimatedReadingTimeMinutes,
  });

  factory DocumentMetrics.empty() {
    return const DocumentMetrics(
      wordCount: 0,
      characterCount: 0,
      lineCount: 0,
      paragraphCount: 0,
      headingCount: 0,
      codeBlockCount: 0,
      linkCount: 0,
      headingDistribution: {},
      estimatedReadingTimeMinutes: 0.0,
    );
  }
}

class MarkdownAnalyzer {
  static DocumentMetrics analyze(String content) {
    if (content.trim().isEmpty) {
      return DocumentMetrics.empty();
    }

    final lines = content.split('\n');
    final lineCount = lines.length;
    final characterCount = content.length;

    // Words extraction
    final words = content.trim().split(RegExp(r'\s+'));
    final wordCount = content.trim().isEmpty ? 0 : words.length;

    int paragraphCount = 0;
    int headingCount = 0;
    int codeBlockCount = 0;
    int linkCount = 0;
    final Map<int, int> headingDistribution = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0};

    bool inCodeBlock = false;
    bool inParagraph = false;

    for (final line in lines) {
      final trimmed = line.trim();

      // Code block toggle
      if (trimmed.startsWith('```')) {
        inCodeBlock = !inCodeBlock;
        if (inCodeBlock) {
          codeBlockCount++;
        }
        continue;
      }

      if (inCodeBlock) {
        continue;
      }

      // Headings
      if (trimmed.startsWith('#')) {
        final match = RegExp(r'^(#{1,6})\s+').firstMatch(trimmed);
        if (match != null) {
          final level = match.group(1)!.length;
          headingCount++;
          headingDistribution[level] = (headingDistribution[level] ?? 0) + 1;
          if (inParagraph) {
            paragraphCount++;
            inParagraph = false;
          }
          continue;
        }
      }

      // Paragraphs and blank lines
      if (trimmed.isEmpty) {
        if (inParagraph) {
          paragraphCount++;
          inParagraph = false;
        }
      } else {
        inParagraph = true;
      }

      // Link counting (basic heuristic)
      final linkMatches = RegExp(r'\[([^\]]+)\]\(([^\)]+)\)').allMatches(line);
      linkCount += linkMatches.length;
    }

    if (inParagraph) {
      paragraphCount++;
    }

    // Standard reading speed: 200 words per minute
    final readingTime = wordCount / 200.0;

    return DocumentMetrics(
      wordCount: wordCount,
      characterCount: characterCount,
      lineCount: lineCount,
      paragraphCount: paragraphCount,
      headingCount: headingCount,
      codeBlockCount: codeBlockCount,
      linkCount: linkCount,
      headingDistribution: headingDistribution,
      estimatedReadingTimeMinutes: double.parse(readingTime.toStringAsFixed(2)),
    );
  }
}
