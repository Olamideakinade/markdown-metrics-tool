import 'package:flutter/material.dart';
import '../engine/markdown_parser.dart';

class MetricsPanel extends StatelessWidget {
  final DocumentMetrics metrics;

  const MetricsPanel({Key? key, required this.metrics}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        border: Border(left: BorderSide(color: Colors.grey.shade800, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Document Metrics',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildMetricRow('Words', metrics.wordCount.toString()),
          _buildMetricRow('Characters', metrics.characterCount.toString()),
          _buildMetricRow('Lines', metrics.lineCount.toString()),
          _buildMetricRow('Paragraphs', metrics.paragraphCount.toString()),
          _buildMetricRow('Headings', metrics.headingCount.toString()),
          _buildMetricRow('Code Blocks', metrics.codeBlockCount.toString()),
          _buildMetricRow('Links', metrics.linkCount.toString()),
          _buildMetricRow('Est. Read Time', '${metrics.estimatedReadingTimeMinutes} min'),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
