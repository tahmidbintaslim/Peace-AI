<div align="center">

# Peace AI

Free, open-source search for the Quran and hadith in Bangla and English.

[![Flutter CI](https://github.com/tahmidbintaslim/Peace-AI/actions/workflows/flutter-ci.yml/badge.svg?branch=main)](https://github.com/tahmidbintaslim/Peace-AI/actions/workflows/flutter-ci.yml)
[![License: MIT](https://img.shields.io/github/license/tahmidbintaslim/Peace-AI)](LICENSE)

</div>

Ask a question in your own words, in Bangla or English, and Peace AI finds
the stored Quran verses and hadith closest in meaning, each shown word for
word with its reference. It never writes an answer, a fatwa or its own
interpretation: **these are search results, not rulings. For a ruling, ask a
scholar.** It is free, with no ads and no tracking.

- Website: https://peace-ai-omega.vercel.app
- Web app: https://peace-ai-omega.vercel.app/app/
- Search API: `POST https://peace-ai-omega.vercel.app/api/search`
- MCP server: `https://peace-ai-omega.vercel.app/api/mcp`
- Widget: `https://peace-ai-omega.vercel.app/widget.js`

The same search powers the "Ask" page of
[Ramadan Planner](https://ramadanplanner.tahmid.space/ask).

<p align="center">
  <img src="site/assets/app-verse.webp" alt="A verse shown with its reference in the app" width="260">
  <img src="site/assets/app-hadith.webp" alt="A hadith shown with its reference and grade" width="260">
</p>

## What is in this repository

| Path | What it is |
| --- | --- |
| `lib/`, `android/`, `ios/`, `web/` | The Flutter app (Ask, Saved, Settings) |
| `site/` | Static landing page, no build step |
| `site/widget.js` | Embeddable search widget |
| `api/search.mjs` | Vercel function: validates a search and forwards it to peace-api |
| `api/mcp.mjs` | Vercel function: MCP server with `search_quran` and `search_hadith` |
| `test/` | Flutter tests and `api_check.mjs`, a self-check for both functions |

See [ARCHITECTURE.md](ARCHITECTURE.md) for how the pieces fit together.

## How search works

The search itself runs in `peace-api`, a Supabase Edge Function that lives in
a separate repository (Shikhbo-AI, `supabase/functions/peace-api`).

- Each question is embedded with **bge-m3** (through a Cloudflare Workers AI
  worker) and matched against the stored texts by meaning and by words
  together, so a question in Bangla finds texts stored in Arabic, Bangla and
  English.
- When the free embedding quota runs out, it falls back to word search;
  Bangla questions then search the Bangla translations.
- Results are returned as stored. Nothing is generated.

In the app, a few greetings and fixed topics (prayer, mercy, patience and
others) have built-in replies. Everything else goes to the search; if the
search is unreachable or rate limited, the app matches words in a small
offline set of 46 verses and 19 hadith (`lib/services/islamic_knowledge_service.dart`).

## Data and its limits

- **Quran:** all 6,236 ayat in Arabic, with the English translation by
  Saheeh International and the Bengali by Muhiuddin Khan, both from
  [Tanzil](https://tanzil.net/trans/) (free for non-commercial use with
  credit; every API response names them in `sources`).
- **Hadith:** 3,723 hadith with English text (some also have Bangla) from
  Sahih al-Bukhari, Sahih Muslim, Sunan Abu Dawud, Jami' at-Tirmidhi,
  Sunan an-Nasa'i, Sunan Ibn Majah, Muwatta Malik, and the forty-hadith
  collections of an-Nawawi, Qudsi and Dehlawi.
  The hadith texts come from Fawaz Ahmed's
  [hadith-api](https://github.com/fawazahmed0/hadith-api) (public domain).
- Both are stored in [Ramadan Planner](https://ramadanplanner.tahmid.space/)'s
  database.

Limits you should know:

- Many hadith have no grade in the source. They are shown as "grade not
  stated"; Peace AI never adds a grade of its own.
- Hadith numbering is per book as stored and may not match sunnah.com or
  print editions.
- Some texts lack one translation; the missing language is not shown.
- Meaning search drops weak matches (score under 0.45), so an unrelated
  question usually gets nothing. The word-only fallback, used when the free
  embedding quota runs out, has no such cut-off.
- The corpus has not been reviewed by a scholar.

## Public API

```bash
curl -s https://peace-ai-omega.vercel.app/api/search \
  -H 'content-type: application/json' \
  -d '{"query": "patience in hardship", "kinds": ["quran", "hadith"], "limit": 3}'
```

| Field | Rule |
| --- | --- |
| `query` | 1-500 characters, Bangla or English |
| `kinds` | optional, any of `"quran"`, `"hadith"` |
| `limit` | optional, integer 1-10 |

Reply: `{ "matches": [...], "notice": "..." }`. Each match has `id`, `kind`,
`score`, `reference`, `referenceBengali` (sometimes), `url` (or null),
`arabic`, `english`, `bengali` (any may be null), `grade` (null when the
source gives none) and, for hadith, `collection`.

Errors: `400` bad request, `429` with `rate_limited` (20 searches a minute
per address) or `daily_limit` (5,000 a day across all users), `503` search
unavailable. CORS is open. You can also call peace-api directly at
`https://nbsbfhtsnitkchclxlwx.supabase.co/functions/v1/peace-api` with the
same request and reply.

## MCP server

`https://peace-ai-omega.vercel.app/api/mcp` is a stateless MCP server over
Streamable HTTP with no authentication. Tools:

- `search_quran` and `search_hadith`, each taking `query` and an optional
  `limit` (1-10, default 5). They return each text's reference, Arabic,
  Bangla, English and (for hadith) grade, plus the notice.

To add it:

- **Claude Code:** `claude mcp add --transport http peace-ai https://peace-ai-omega.vercel.app/api/mcp`
- **Claude (web or desktop):** Settings, Connectors, Add custom connector,
  paste the URL.
- **ChatGPT:** with developer mode on, Settings, Connectors, Create, paste the
  URL.
- **Cursor, VS Code and others:**
  `{ "mcpServers": { "peace-ai": { "url": "https://peace-ai-omega.vercel.app/api/mcp" } } }`

## Website widget

```html
<script src="https://peace-ai-omega.vercel.app/widget.js" data-lang="bn"></script>
```

The widget draws a search box where the tag is, inside a shadow root so your
page's styles do not leak in, and lists up to five texts with references,
grades and the notice. `data-lang="bn"` (the default) shows Bangla labels and
Bangla first; `data-lang="en"` shows English labels and English first. It
calls peace-api directly and has no dependencies.

## Running it

You need Flutter 3.24.5 (what CI uses) and Node 18+ for the API check.

```bash
git clone https://github.com/tahmidbintaslim/Peace-AI.git
cd Peace-AI
flutter pub get
flutter run -d chrome        # or an Android/iOS device
flutter test
node test/api_check.mjs      # API and MCP self-check, no network

python3 -m http.server --directory site 8080   # landing page
```

Run locally, the web app calls `/api/search` on its own host, which does not
exist without Vercel, so it falls back to the offline set; Android and iOS
builds call the live API. Platform requirements, release builds and the
Vercel deployment are in [SETUP.md](SETUP.md).

## Direction

Rules the project keeps:

- **No rulings.** For a ruling, it tells you to ask a scholar.
- **No answer without a source.** Every text shown is the stored original
  with its reference.
- **Grades only when the source gives one.**
- **Free, no ads, no tracking.**

Planned next: hadith grades from sources that state them, numbering checked
against sunnah.com, review by a scholar, and a "report an error" button on
every answer.

## Contributing, security, licence

Issues and pull requests are welcome: see [CONTRIBUTING.md](CONTRIBUTING.md).
Report vulnerabilities as described in [SECURITY.md](SECURITY.md).
Changes are listed in [CHANGELOG.md](CHANGELOG.md).

MIT. See [LICENSE](LICENSE). The bundled Amiri and Anek Bangla fonts are under
the SIL Open Font License (`assets/fonts/`).
