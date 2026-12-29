import 'package:flutter/material.dart';
import '../models/message.dart';
import '../services/ai_response_service.dart';
import '../services/meaning_search.dart';
import '../services/language_service.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/common.dart';
import 'settings_screen.dart';

class ChatScreen extends StatefulWidget {
  final String? initialQuery;

  const ChatScreen({super.key, this.initialQuery});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [];
  final AIResponseService _aiService =
      AIResponseService(meaningSearch: searchByMeaning);
  final ScrollController _scrollController = ScrollController();
  bool _searching = false;

  @override
  void initState() {
    super.initState();
    final query = widget.initialQuery?.trim() ?? '';
    if (query.isNotEmpty && query.length <= maxQueryLength) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _ask(query));
    }
  }

  Future<void> _ask(String text) async {
    if (text.trim().isEmpty || _searching) return;

    // Show the question at once; the search takes a second or two.
    final question = Message(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      text: text.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );
    setState(() {
      _searching = true;
      _messages.add(question);
    });
    _showFromTop(question);
    final reply = await _aiService.generateResponse(
      text,
      bangla: context.isBangla,
    );
    if (!mounted) return;

    setState(() {
      _searching = false;
      _messages.add(reply);
    });
    _showFromTop(question);
  }

  /// Puts the question at the top, so the closest text is the first one read.
  void _showFromTop(Message question) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = GlobalObjectKey(question).currentContext;
      if (target != null) Scrollable.ensureVisible(target);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bangla = context.isBangla;
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            BrandMark(),
            SizedBox(width: 12),
            Flexible(
              child: Text('Peace AI', overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => LanguageService.setLocale(
              Locale(bangla ? 'en' : 'bn'),
            ),
            child: Text(bangla ? 'English' : 'বাংলা'),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => showAboutPeaceAI(context),
            tooltip: context.tr('পরিচিতি', 'About'),
          ),
          const SizedBox(width: 4),
        ],
      ),
      // Keeps a readable line length on wide screens.
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Expanded(
                child: _messages.isEmpty
                    ? _Welcome(onAsk: _ask)
                    // Not lazy: _showFromTop needs every message laid out.
                    : SingleChildScrollView(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final message in _messages)
                              MessageBubble(
                                key: GlobalObjectKey(message),
                                message: message,
                                onRetry: _ask,
                              ),
                            if (_searching) const _Searching(),
                          ],
                        ),
                      ),
              ),
              ChatInput(onSendMessage: _ask, enabled: !_searching),
            ],
          ),
        ),
      ),
    );
  }
}

/// The empty chat: what this does, and questions to start with.
class _Welcome extends StatelessWidget {
  final ValueChanged<String> onAsk;

  const _Welcome({required this.onAsk});

  static const List<(String, String)> _examples = [
    ('বিপদে ধৈর্য ধরার কথা', 'Patience in hardship'),
    ('মা-বাবার সাথে কেমন আচরণ করব?', 'How should I treat my parents?'),
    ('দান করলে কি সম্পদ কমে?', 'Does charity reduce wealth?'),
    ('আল্লাহ কি ক্ষমা করবেন?', 'Will Allah forgive me?'),
    ('নামাজের গুরুত্ব', 'The importance of prayer'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
      children: [
        Text(
          context.tr(
            'কুরআন ও হাদিসে অর্থ দিয়ে খুঁজুন',
            'Search the Quran and hadith by meaning',
          ),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
        Text(
          context.tr(
            'নিজের ভাষায় লিখুন। সবচেয়ে কাছাকাছি আয়াত ও হাদিস হুবহু, সূত্রসহ দেখাব।',
            'Write in your own words. You get the closest verses and hadith, '
                'word for word, each with its reference.',
          ),
          style: theme.textTheme.bodyLarge?.copyWith(color: muted),
        ),
        const SizedBox(height: 24),
        for (final (bn, en) in _examples)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                title: Text(context.tr(bn, en)),
                trailing: const Icon(Icons.search_rounded),
                onTap: () => onAsk(context.tr(bn, en)),
              ),
            ),
          ),
        const SizedBox(height: 16),
        Text(
          context.tr(
            'লেখাগুলো কোনো আলেম যাচাই করেননি। ফতোয়ার জন্য আলেমকে জিজ্ঞাসা করুন।',
            'The texts have not been reviewed by a scholar. For a ruling, ask '
                'a scholar.',
          ),
          style: theme.textTheme.bodySmall?.copyWith(color: muted),
        ),
      ],
    );
  }
}

class _Searching extends StatelessWidget {
  const _Searching();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
        child: Row(
          children: [
            const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 12),
            Text(context.tr('খোঁজা হচ্ছে…', 'Searching…')),
          ],
        ),
      ),
    );
  }
}
