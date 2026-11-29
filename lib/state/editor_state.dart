import 'package:flutter/foundation.dart';
import '../engine/markdown_parser.dart';

class EditorState extends ChangeNotifier {
  String _content = '';
  DocumentMetrics _metrics = DocumentMetrics.empty();

  String get content => _content;
  DocumentMetrics get metrics => _metrics;

  void updateContent(String newContent) {
    _content = newContent;
    _metrics = MarkdownAnalyzer.analyze(_content);
    notifyListeners();
  }

  void loadSample() {
    updateContent('''# Architecture Overview

This document describes the core modules of the project.

## Component List

- Engine Layer
- State Management
- User Interface

```dart
void main() {
  runApp(MyApp());
}
```

For more details, see [Documentation](https://example.com).
''');
  }
}
