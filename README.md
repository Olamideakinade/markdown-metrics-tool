# Markdown Metrics Tool

[![GitHub Repository](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github)](https://github.com/Olamideakinade/markdown-metrics-tool)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

![Project Snapshot](preview.svg)

`markdown-metrics-tool` is a lightweight utility built with Flutter that parses Markdown documents in real-time, computing structural metrics such as word count, reading time, heading depth distribution, link density, and blockquote frequency.

## Key Capabilities

- **Structural AST Parsing**: Uses standard syntax trees to evaluate heading hierarchies, list items, code blocks, and inline elements.
- **Readability Estimation**: Computes standard reading time metrics based on adjustable words-per-minute thresholds.
- **Link Audit**: Extracts and categorizes internal anchors, external URLs, and missing alt-text references.
- **Cross-Platform Execution**: Compiles natively to desktop, mobile, and web targets from a single Dart codebase.

## Architecture & Design

The codebase is structured around three core layers:

1. **Engine (`lib/engine/`)**: Pure Dart text-processing pipeline. Takes raw Markdown strings, executes tokenizer and block-parser routines, and builds an immutable `DocumentMetrics` snapshot without touching UI threads.
2. **State (`lib/state/`)**: ChangeNotifier-based state management that holds active text buffers, parsing status, and configuration parameters.
3. **UI (`lib/widgets/`)**: Modular widgets rendering the live editor split-pane, metrics dashboard cards, and audit summary panels.

## Quickstart

Ensure you have the Flutter SDK installed (v3.0.0 or higher).

```bash
# Clone the repository
git clone https://github.com/Olamideakinade/markdown-metrics-tool.git
cd markdown-metrics-tool

# Install dependencies
flutter pub get

# Run unit tests
flutter test

# Launch desktop or web preview
flutter run -d chrome
```

## License

MIT License. See `LICENSE` for details.
