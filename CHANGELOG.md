# Changelog

All notable changes to the Peace AI project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- The app in Bangla or English, chosen in Settings or with `?lang=`; `?q=`
  opens the web app or home page with a question.
- Search on the home page, a map of all 6,236 ayat that lights up the matches,
  a comparison with Quran.com, Sunnah.com and Al Hadith, and `/developers`,
  `/privacy` and 404 pages.
- Search of the whole Quran (6,236 ayat) and 36,189 hadith from ten
  collections by meaning, in Bangla or English, through peace-api
  (bge-m3 embeddings of both languages, hybrid meaning and word search). The app shows up to
  three stored texts with their references and hadith grades, or "not
  stated" when the source gives none.
- `POST /api/search`, a public search API (rate limited to 20 a minute per
  address and 5,000 a day site-wide).
- `/api/mcp`, an MCP server with `search_quran` and `search_hadith`.
- `site/widget.js`, an embeddable search widget (Bangla or English).
- Static landing page in `site/`, deployed with the web app on Vercel at
  https://peace-ai-omega.vercel.app.
- Bookmarks, a share-to-clipboard dialog, Settings with a System/Light/Dark
  theme switch and content statistics, and topic chips.

### Changed
- The app, site and widget call peace-api directly, in its database's region,
  so searches are faster and each reader has their own rate limit.
- When the free embedding quota runs out, search falls back to word search;
  Bangla questions then search the Bangla translations.
- If the search is unreachable, the app matches words in its offline set of
  46 verses and 19 hadith instead of fixed keyword replies.
- Replies say they are search results, not rulings, and point to a scholar
  for rulings.

### Removed
- The splash screen and the fixed topic replies in the app.
- Stale prototype documents (COMPLETION_SUMMARY, PROJECT_SUMMARY,
  QUICK_REFERENCE, FEATURES, APPLICATION_FLOW).

## [1.0.0] - 2025-11-17

### Added
- First prototype: a Flutter chat app for Android, iOS and web that
  answered fixed keywords with a few built-in Quran verses and hadith.
- Splash screen, light and dark themes, unit and widget tests, GitHub
  Actions CI and the MIT licence.
