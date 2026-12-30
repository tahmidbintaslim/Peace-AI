# Architecture

Peace AI has three front ends and one search backend. None of the code in
this repository searches the full corpus itself; that happens in peace-api.

```
API caller  ──► /api/search (api/search.mjs) ──┐
MCP client  ──► /api/mcp    (api/mcp.mjs)    ──┼──► peace-api (Supabase Edge Function)
App, site, widget.js, Ramadan Planner ─────────┘        │
                                                        ├─ bge-m3 embeddings (Cloudflare Workers AI)
                                                        └─ Postgres: 6,236 ayat, 36,189 hadith
```

## peace-api

Lives in the Shikhbo-AI repository at `supabase/functions/peace-api`.
Public URL: `https://nbsbfhtsnitkchclxlwx.supabase.co/functions/v1/peace-api`.

- `POST {query, kinds?: ["quran","hadith"], limit?: 1-10}` returns
  `{matches: [{id, kind, score, reference, referenceBengali?, url, arabic, english, bengali, grade, collection?}], notice}`.
- Hybrid search: meaning (one bge-m3 vector per text, from its Bangla and
  English) plus words in both languages. When the free embedding quota is
  used up it falls back to word search.
- Browsers and the app add `?forceFunctionRegion=ap-northeast-2` so the function
  runs next to its database; the Vercel functions run in `icn1` for the same reason.
- Rate limits: 20 requests a minute per address and 5,000 a day site-wide
  (`429` with `rate_limited` or `daily_limit`). The app, site and widget call
  peace-api directly so that each reader has their own limit.

## Vercel functions (`api/`)

Both are plain ES modules with no dependencies, exporting `POST`/`OPTIONS`
(and `GET` for MCP) web handlers.

- `api/search.mjs` validates the body (query 1-500 characters, kinds,
  limit 1-10), forwards it to peace-api and passes the status and body
  through. CORS is open.
- `api/mcp.mjs` is a stateless MCP server (Streamable HTTP, JSON responses,
  protocol `2025-06-18`). It answers `initialize`, `ping`, `tools/list` and
  `tools/call` for `search_quran` and `search_hadith`, and formats each
  match as plain text. Batches and server-to-client streams are not
  supported.

`test/api_check.mjs` exercises both with a mocked `fetch`.

## Widget (`site/widget.js`)

A self-contained script that renders a form inside a shadow root, calls
peace-api directly with `limit: 5`, and writes results with `textContent`
only, so API text is never parsed as HTML.

## Flutter app (`lib/`)

```
main.dart                 Opens the tab shell; reads ?lang= and ?q= on the web
theme.dart                Colours, type scale, component themes
models/                   Message, QuranVerse, Hadith, SearchMatch
screens/                  Tab shell (Ask, Saved, Settings), chat,
                          bookmarks, settings and content statistics
services/
  ai_response_service.dart        Picks the reply for a question
  meaning_search.dart             Client for peace-api
  islamic_knowledge_service.dart  Offline set: 46 verses, 19 hadith
  bookmark_service.dart           Bookmarks in shared_preferences
  language_service.dart           Bangla or English, in shared_preferences
  theme_service.dart              Chosen theme in shared_preferences
  share_service.dart              Copy a reply to the clipboard
widgets/                  Message bubble, chat input, shared pieces
```

`AIResponseService` checks, in order: a greeting;
otherwise the meaning search (up to three matches). If the search fails, is
rate limited or returns nothing, it ranks the offline set by matching whole
words. Words match whole words only, and a trailing "s" is ignored.

Screens keep their own state; the theme is a `ValueNotifier` in
`ThemeService`. Bookmarks and the theme and language choices persist in
`shared_preferences`.

## Landing site and deployment

`site/` is static HTML, CSS and a little JS in Bangla with an English
switch: `index.html`, `developers.html` (setup for AI tools, the widget and the
API) and `privacy.html`. `lang.js` holds the English text and the switch,
`main.js` the search, and `map.js` draws one dot per ayah on a canvas. `vercel.json` builds the Flutter web app into `/app/` and copies
`site/` to the root; Vercel serves `api/*.mjs` as functions. See
[SETUP.md](SETUP.md).
