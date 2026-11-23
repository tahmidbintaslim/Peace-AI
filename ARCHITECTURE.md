# Architecture

Peace AI has three front ends and one search backend. None of the code in
this repository searches the full corpus itself; that happens in peace-api.

```
Flutter app ──► /api/search (api/search.mjs) ──┐
MCP client  ──► /api/mcp    (api/mcp.mjs)    ──┼──► peace-api (Supabase Edge Function)
widget.js / Ramadan Planner ───────────────────┘        │
                                                        ├─ bge-m3 embeddings (Cloudflare Workers AI)
                                                        └─ Postgres: 6,236 ayat, 3,723 hadith
```

## peace-api

Lives in the Shikhbo-AI repository at `supabase/functions/peace-api`.
Public URL: `https://nbsbfhtsnitkchclxlwx.supabase.co/functions/v1/peace-api`.

- `POST {query, kinds?: ["quran","hadith"], limit?: 1-10}` returns
  `{matches: [{id, kind, score, reference, referenceBengali?, url, arabic, english, bengali, grade, collection?}], notice}`.
- Hybrid search: meaning (bge-m3 vectors) plus words. When the free
  embedding quota is used up it falls back to word search, and Bangla
  questions search the Bangla translations.
- Rate limits: 20 requests a minute per address and 5,000 a day site-wide
  (`429` with `rate_limited` or `daily_limit`).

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
main.dart                 Routes: / (splash), /chat (tab shell)
theme.dart                Colours, type scale, component themes
models/                   Message, QuranVerse, Hadith, SearchMatch
screens/                  Splash, tab shell (Ask, Saved, Settings), chat,
                          bookmarks, settings and content statistics
services/
  ai_response_service.dart        Picks the reply for a question
  meaning_search.dart             Client for /api/search
  islamic_knowledge_service.dart  Offline set: 46 verses, 19 hadith
  bookmark_service.dart           Bookmarks in shared_preferences
  theme_service.dart              Chosen theme in shared_preferences
  share_service.dart              Copy a reply to the clipboard
widgets/                  Message bubble, chat input, shared pieces
```

`AIResponseService` checks, in order: a greeting; a fixed topic word
(prayer, mercy, patience, ...) with its built-in verse or hadith; "help";
otherwise the meaning search (up to three matches). If the search fails, is
rate limited or returns nothing, it ranks the offline set by matching whole
words. Words match whole words only, and a trailing "s" is ignored.

Screens keep their own state; the theme is a `ValueNotifier` in
`ThemeService`. Bookmarks and the theme choice persist in
`shared_preferences`. The web build calls
`/api/search` on its own host; Android and iOS call
`https://peace-ai-omega.vercel.app/api/search`.

## Landing site and deployment

`site/` is static HTML, CSS and a little JS in Bangla with an English
switch. `vercel.json` builds the Flutter web app into `/app/` and copies
`site/` to the root; Vercel serves `api/*.mjs` as functions. See
[SETUP.md](SETUP.md).
