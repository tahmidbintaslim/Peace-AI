# Security policy

## Supported versions

Peace AI is a prototype with no tagged releases. Only the latest commit on
`main` receives fixes.

## Reporting a vulnerability

Please do not open a public issue for a security problem. Email
tahmidbintaslimrafi@gmail.com with:

- A description of the issue and its impact
- Steps to reproduce, or a proof of concept
- The commit or version you tested

There is no fixed response time for this small project. Once
an issue is confirmed, the fix lands on `main`.

## Scope

In scope: the Flutter app, the landing site and widget (`site/`), and the
Vercel functions `api/search.mjs` and `api/mcp.mjs`. The app sends search
questions to `/api/search`, which forwards them to peace-api; nothing else
leaves the device, and bookmarks stay on it in `shared_preferences`.
peace-api itself lives in the Shikhbo-AI repository; report issues in it
the same way. Reports about Quran or hadith
text (wrong wording or references) are content bugs, not security issues;
please open a regular issue for those.
