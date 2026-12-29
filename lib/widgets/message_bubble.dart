import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/islamic_content.dart';
import '../models/message.dart';
import '../services/bookmark_service.dart';
import '../services/islamic_knowledge_service.dart';
import '../services/language_service.dart';
import '../services/share_service.dart';
import '../theme.dart';

class MessageBubble extends StatefulWidget {
  final Message message;

  /// Asks the question again after a failed search.
  final ValueChanged<String>? onRetry;

  const MessageBubble({super.key, required this.message, this.onRetry});

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> {
  static final IslamicKnowledgeService _knowledge = IslamicKnowledgeService();
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _checkBookmarkStatus();
  }

  Future<void> _checkBookmarkStatus() async {
    final bookmarked = await BookmarkService.isBookmarked(widget.message.id);
    if (mounted) {
      setState(() => _isBookmarked = bookmarked);
    }
  }

  Future<void> _toggleBookmark() async {
    if (_isBookmarked) {
      await BookmarkService.removeBookmark(widget.message.id);
    } else {
      await BookmarkService.bookmarkMessage(widget.message);
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isBookmarked
              ? context.tr('সরানো হয়েছে', 'Removed')
              : context.tr('সংরক্ষণ হয়েছে', 'Saved')),
          duration: const Duration(seconds: 1),
        ),
      );
    }
    await _checkBookmarkStatus();
  }

  @override
  Widget build(BuildContext context) {
    final message = widget.message;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (message.isUser) {
      return Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Container(
          margin:
              const EdgeInsetsDirectional.only(start: 48, top: 6, bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message.text,
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.onPrimary),
          ),
        ),
      );
    }

    final small = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The explanation is secondary to the scripture below it.
          Text(
            message.text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          for (final reference in message.references ?? const <String>[])
            _TextBlock(match: _knowledge.matchFor(reference)),
          for (final match in message.matches ?? const <SearchMatch>[])
            _TextBlock(match: match),
          if (message.retryQuery case final query? when widget.onRetry != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: OutlinedButton.icon(
                  onPressed: () => widget.onRetry!(query),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: Text(context.tr('আবার চেষ্টা করুন', 'Try again')),
                ),
              ),
            ),
          // Only replies that quote a source are worth saving or sharing.
          if ((message.references?.isNotEmpty ?? false) ||
              (message.matches?.isNotEmpty ?? false))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Text(_formatTime(message.timestamp), style: small),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: _toggleBookmark,
                    icon: Icon(
                      _isBookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 18,
                    ),
                    label: Text(_isBookmarked
                        ? context.tr('সংরক্ষিত', 'Saved')
                        : context.tr('সংরক্ষণ', 'Save')),
                  ),
                  TextButton.icon(
                    onPressed: () => ShareService.showShareDialog(
                      context,
                      message,
                    ),
                    icon: const Icon(Icons.ios_share_rounded, size: 18),
                    label: Text(context.tr('শেয়ার', 'Share')),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    final text = '$hour:$minute';
    return context.isBangla ? banglaDigits(text) : text;
  }
}

/// A verse or hadith on a pale green block: its reference, the Arabic, the
/// translation in the app language, and for a hadith its grade as the source
/// gives it.
class _TextBlock extends StatefulWidget {
  final SearchMatch match;

  const _TextBlock({required this.match});

  @override
  State<_TextBlock> createState() => _TextBlockState();
}

class _TextBlockState extends State<_TextBlock> {
  // Some hadith run to several screens; those open on request.
  static const int _longText = 700;
  bool _open = false;

  // Arabic-Indic digits, as printed inside the verse-end mark.
  static String _arabicDigits(String number) {
    return number
        .split('')
        .map((d) => String.fromCharCode(0x0660 + int.parse(d)))
        .join();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final match = widget.match;
    final bangla = context.isBangla;
    final arabic = match.arabic ?? '';
    final english = match.english ?? '';
    final bengali = match.bengali ?? '';
    // The other language stands in when the source has no translation.
    final translation =
        (bangla && bengali.isNotEmpty) || english.isEmpty ? bengali : english;
    final cut =
        !_open && (arabic.length > _longText || translation.length > _longText);
    final reference = bangla
        ? banglaDigits(match.referenceBengali ?? match.reference)
        : match.reference;
    final small = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final verse = RegExp(r':(\d+)$').firstMatch(match.reference)?[1];

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            [
              if (match.isHadith) context.tr('হাদিস', 'Hadith'),
              if (match.isQuran) context.tr('কুরআন', 'Quran'),
              reference,
            ].join('  ·  '),
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.secondary,
            ),
          ),
          if (arabic.isNotEmpty) ...[
            // Room for the pause marks, which rise above the first line.
            const SizedBox(height: 16),
            Text.rich(
              TextSpan(
                text: arabic,
                children: [
                  // U+06DD, the end-of-ayah mark: the font draws it as a
                  // roundel around the verse number.
                  if (match.isQuran && verse != null)
                    TextSpan(
                      text: ' ۝${_arabicDigits(verse)}',
                      style: TextStyle(color: colors.secondary),
                      semanticsLabel: ' ',
                    ),
                ],
              ),
              textDirection: TextDirection.rtl,
              maxLines: cut ? 4 : null,
              overflow: cut ? TextOverflow.ellipsis : null,
              style: TextStyle(
                fontFamily: arabicFont,
                fontSize: match.isHadith ? 22 : 28,
                height: 2,
                color: colors.onSurface,
              ),
            ),
          ],
          if (translation.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              translation,
              maxLines: cut ? 8 : null,
              overflow: cut ? TextOverflow.ellipsis : null,
              style: theme.textTheme.bodyLarge?.copyWith(height: 28 / 17),
            ),
          ],
          if (cut)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => setState(() => _open = true),
                child: Text(context.tr('পুরোটা পড়ুন', 'Read the full text')),
              ),
            ),
          if (match.narrator != null) ...[
            const SizedBox(height: 6),
            Text('Narrated by ${match.narrator}', style: small),
          ],
          if (match.isHadith) ...[
            const SizedBox(height: 6),
            Text(
              context.tr(
                'মান: ${match.grade ?? 'উৎসে উল্লেখ নেই'}',
                'Grade: ${match.grade ?? 'not stated in the source'}',
              ),
              style: small,
            ),
          ],
          if (match.url case final url?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => launchUrl(
                  Uri.parse(url),
                  mode: LaunchMode.externalApplication,
                ),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(
                  match.isHadith
                      ? context.tr('উৎসে দেখুন', 'Open the source')
                      : context.tr('Quran.com-এ দেখুন', 'Open on Quran.com'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
