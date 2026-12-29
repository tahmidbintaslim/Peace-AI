import 'package:flutter/material.dart';
import '../services/islamic_knowledge_service.dart';
import '../services/language_service.dart';
import '../services/theme_service.dart';
import '../widgets/common.dart';

/// What the answers are, in plain words. Shown in the About dialog.
String sourceNotice(IslamicKnowledgeService knowledge, {bool bangla = false}) {
  final verses = knowledge.totalVerses;
  final hadiths = knowledge.totalHadiths;
  if (bangla) {
    return banglaDigits(
      'প্রশ্নটি অনলাইনে পুরো কুরআন এবং দশটি সংকলনের প্রায় ৩,৭০০ হাদিসে অর্থ '
      'মিলিয়ে খোঁজা হয়। ইন্টারনেট না থাকলে অ্যাপে রাখা $verses টি আয়াত ও '
      '$hadiths টি হাদিস থেকে দেখানো হয়।\n\nএকটি এআই মডেল শুধু কাছাকাছি লেখা '
      'বেছে দেয়, নিজে কিছু লেখে না। প্রতিটি লেখা সংরক্ষিত রূপেই, সূত্রসহ দেখানো '
      'হয়। উৎসে থাকলে তবেই হাদিসের মান দেখানো হয়।\n\nলেখাগুলো কোনো আলেম যাচাই '
      'করেননি, তাই নির্ভরযোগ্য উৎসের সাথে মিলিয়ে নিন। ফতোয়ার জন্য আলেমকে '
      'জিজ্ঞাসা করুন।',
    );
  }
  return 'Questions are searched by meaning across the whole Quran and '
      'about 3,700 hadiths from ten collections, online. Without a '
      'connection, answers come from a small built-in set of $verses Quran '
      'verses and $hadiths hadiths.\n\nAn AI search model picks the closest '
      'texts but writes nothing; each text is shown exactly as stored, with '
      'its reference. Hadith grades are shown only when the source gives '
      'one.\n\nThe texts have not been reviewed by a scholar, so check them '
      'against a trusted source. For a ruling, ask a scholar.';
}

void showAboutPeaceAI(BuildContext context) {
  final notice = sourceNotice(
    IslamicKnowledgeService(),
    bangla: context.isBangla,
  );
  final sources = context.tr(
    'কুরআনের অনুবাদ: মুহিউদ্দীন খান (বাংলা) ও Saheeh International (ইংরেজি), '
        'Tanzil (tanzil.net) থেকে। হাদিস: Fawaz Ahmed-এর hadith-api, পাবলিক '
        'ডোমেইন।\n\nবিনামূল্যে ও ওপেন সোর্স (MIT)। বিজ্ঞাপন বা ট্র্যাকিং নেই। আপনার '
        'লেখা প্রশ্ন অনুসন্ধানে পাঠানো হয়, অ্যাপ তা জমা রাখে না।',
    'Quran translations: Saheeh International (English) and Muhiuddin Khan '
        '(Bengali), from Tanzil (tanzil.net). Hadith: hadith-api by Fawaz '
        'Ahmed, public domain.\n\nFree and open source (MIT licence). No ads '
        'and no tracking. A question you type is sent to the search, and not '
        'stored by the app.',
  );
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(context.tr('Peace AI পরিচিতি', 'About Peace AI')),
      content: SingleChildScrollView(child: Text('$notice\n\n$sources')),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(context.tr('বন্ধ করুন', 'Close')),
        ),
      ],
    ),
  );
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('সেটিংস', 'Settings'))),
      body: _Page(
        children: [
          _SectionHeader(context.tr('ভাষা', 'Language')),
          SurfaceCard(
            padding: const EdgeInsets.all(12),
            child: SegmentedChoice<String>(
              options: const {'bn': 'বাংলা', 'en': 'English'},
              value: context.isBangla ? 'bn' : 'en',
              onChanged: (code) => LanguageService.setLocale(Locale(code)),
            ),
          ),
          _SectionHeader(context.tr('থিম', 'Theme')),
          SurfaceCard(
            padding: const EdgeInsets.all(12),
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: ThemeService.mode,
              builder: (context, mode, _) => SegmentedChoice<ThemeMode>(
                options: {
                  ThemeMode.system: context.tr('ডিভাইসের মতো', 'System'),
                  ThemeMode.light: context.tr('হালকা', 'Light'),
                  ThemeMode.dark: context.tr('গাঢ়', 'Dark'),
                },
                value: mode,
                onChanged: ThemeService.setMode,
              ),
            ),
          ),
          _SectionHeader(context.tr('পরিচিতি', 'About')),
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _Row(
                  icon: Icons.info_outline_rounded,
                  title: context.tr('Peace AI পরিচিতি', 'About Peace AI'),
                  subtitle: context.tr(
                    'উত্তর কোথা থেকে আসে',
                    'Where the answers come from',
                  ),
                  onTap: () => showAboutPeaceAI(context),
                ),
                const Divider(indent: 76),
                _Row(
                  icon: Icons.auto_stories_outlined,
                  title: context.tr('অফলাইনে যা আছে', 'What works offline'),
                  subtitle: context.tr(
                    'অ্যাপে রাখা আয়াত ও হাদিস',
                    'Verses and hadith kept in the app',
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StatisticsScreen(),
                    ),
                  ),
                ),
                const Divider(indent: 76),
                _Row(
                  icon: Icons.label_outline_rounded,
                  title: context.tr('সংস্করণ', 'Version'),
                  subtitle: '1.1.0',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A scrolling column of cards, kept to a readable width on wide screens.
class _Page extends StatelessWidget {
  final List<Widget> children;

  const _Page({required this.children});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: children,
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _Row({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: IconTile(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: onTap == null ? null : const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Counts taken from the dataset itself, never typed in by hand.
class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final knowledge = IslamicKnowledgeService();
    final collections = knowledge.hadithCollections.entries.toList();
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    Widget count(IconData icon, int value, String label) {
      return Expanded(
        child: SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconTile(icon),
              const SizedBox(height: 12),
              Text(context.isBangla ? banglaDigits('$value') : '$value',
                  style: theme.textTheme.headlineMedium),
              Text(label, style: muted),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
          title: Text(context.tr('অফলাইনে যা আছে', 'What works offline'))),
      body: _Page(
        children: [
          _SectionHeader(context.tr('কুরআন', 'Quran')),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                count(Icons.auto_stories_outlined, knowledge.totalVerses,
                    context.tr('আয়াত', 'verses')),
                const SizedBox(width: 8),
                count(
                  Icons.format_list_numbered_rounded,
                  knowledge.getSurahNames().length,
                  context.tr('সূরা থেকে নেওয়া', 'surahs they come from'),
                ),
              ],
            ),
          ),
          _SectionHeader(context.tr('হাদিস', 'Hadith')),
          Row(
            children: [
              count(Icons.format_quote_rounded, knowledge.totalHadiths,
                  context.tr('হাদিস', 'hadiths')),
            ],
          ),
          const SizedBox(height: 8),
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < collections.length; i++) ...[
                  if (i > 0) const Divider(indent: 16),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    title: Text(collections[i].key),
                    trailing: Text(
                      context.isBangla
                          ? banglaDigits('${collections[i].value}')
                          : '${collections[i].value}',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              context.tr(
                'লেখাগুলো কোনো আলেম যাচাই করেননি।',
                'The texts have not been reviewed by a scholar.',
              ),
              style: muted,
            ),
          ),
        ],
      ),
    );
  }
}
