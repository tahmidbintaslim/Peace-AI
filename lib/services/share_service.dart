import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/message.dart';
import 'islamic_knowledge_service.dart';
import 'language_service.dart';

class ShareService {
  /// Share a message text
  static Future<void> shareMessage(
      BuildContext context, Message message) async {
    final text = formatMessage(message);
    await _copyToClipboard(context, text);
  }

  /// The reply as plain text: the explanation, then each verse or hadith
  /// from the dataset followed by its reference.
  static String formatMessage(Message message) {
    final knowledge = IslamicKnowledgeService();
    final buffer = StringBuffer();
    final matches = [
      for (final r in message.references ?? const <String>[])
        knowledge.matchFor(r),
      ...?message.matches,
    ];
    buffer.writeln(message.text);

    for (final match in matches) {
      buffer.writeln();
      for (final text in [match.arabic, match.bengali, match.english]) {
        if (text != null && text.isNotEmpty) buffer.writeln(text);
      }
      if (match.narrator != null) {
        buffer.writeln('Narrated by ${match.narrator}');
      }
      if (match.isHadith) {
        buffer.writeln('Grade: ${match.grade ?? 'not stated in the source'}');
      }
      buffer.writeln('(${match.reference})');
      if (match.url != null) buffer.writeln(match.url);
    }

    buffer.writeln();
    buffer.writeln('---');
    buffer.writeln('Shared from Peace AI');

    return buffer.toString();
  }

  /// Copy text to clipboard
  static Future<void> _copyToClipboard(
      BuildContext context, String text) async {
    await Clipboard.setData(ClipboardData(text: text));

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr('কপি হয়েছে', 'Copied')),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  /// Show share dialog with options
  static void showShareDialog(BuildContext context, Message message) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr('শেয়ার করুন', 'Share answer')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy_rounded),
              title: Text(context.tr('কপি করুন', 'Copy text')),
              onTap: () {
                Navigator.pop(dialogContext);
                shareMessage(context, message);
              },
            ),
            ListTile(
              leading: const Icon(Icons.text_snippet_outlined),
              title: Text(context.tr('লেখাটি দেখুন', 'View text')),
              onTap: () {
                Navigator.pop(dialogContext);
                _showFormattedText(context, message);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr('বাতিল', 'Cancel')),
          ),
        ],
      ),
    );
  }

  /// Show formatted text dialog
  static void _showFormattedText(BuildContext context, Message message) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr('লেখা', 'Text')),
        content: SingleChildScrollView(
          child: SelectableText(
            formatMessage(message),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              shareMessage(context, message);
            },
            child: Text(context.tr('কপি', 'Copy')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr('বন্ধ করুন', 'Close')),
          ),
        ],
      ),
    );
  }
}
