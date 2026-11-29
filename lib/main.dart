import 'package:flutter/material.dart';
import 'state/editor_state.dart';
import 'widgets/metrics_panel.dart';

void main() {
  runApp(const MarkdownMetricsApp());
}

class MarkdownMetricsApp extends StatelessWidget {
  const MarkdownMetricsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Markdown Metrics Tool',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primarySwatch: Colors.blue,
      ),
      home: const EditorHomeScreen(),
    );
  }
}

class EditorHomeScreen extends StatefulWidget {
  const EditorHomeScreen({Key? key}) : super(key: key);

  @override
  State<EditorHomeScreen> createState() => _EditorHomeScreenState();
}

class _EditorHomeScreenState extends State<EditorHomeScreen> {
  late final EditorState _editorState;
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _editorState = EditorState();
    _textController = TextEditingController();
    _textController.addListener(() {
      _editorState.updateContent(_textController.text);
    });
    _editorState.loadSample();
    _textController.text = _editorState.content;
  }

  @override
  void dispose() {
    _textController.dispose();
    _editorState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Markdown Metrics Tool'),
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Load Sample',
            onPressed: () {
              _editorState.loadSample();
              _textController.text = _editorState.content;
            },
          ),
        ],
      ),
      body: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  color: Colors.white,
                ),
                decoration: const InputDecoration(
                  hintText: 'Type or paste markdown here...',
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: AnimatedBuilder(
              animation: _editorState,
              builder: (context, _) {
                return MetricsPanel(metrics: _editorState.metrics);
              },
            ),
          ),
        ],
      ),
    );
  }
}
