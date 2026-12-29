// POST /api/search { "query": string, "kinds"?: ["quran"|"hadith"], "limit"?: 1-10 }
//   -> { "matches": Match[], "notice": string, "sources": {...} }
//
// A thin proxy to peace-api, which searches all of the Quran and the stored
// hadith collections by meaning. It only returns stored texts with their
// references; it never writes an answer. peace-api applies the rate limits.
export const PEACE_API = "https://nbsbfhtsnitkchclxlwx.supabase.co/functions/v1/peace-api";
// Runs peace-api next to its database (Seoul); without this it starts near the
// caller and every query crosses the world several times.
const REGION = "ap-northeast-2";
const MAX_QUERY = 500;
const KINDS = ["quran", "hadith"];

const json = (body, status = 200) =>
  Response.json(body, { status, headers: { "access-control-allow-origin": "*" } });

/** Calls peace-api in its database's region, or in any region if that one fails. */
export async function askPeaceApi(body) {
  const call = (headers) =>
    fetch(PEACE_API, {
      method: "POST",
      headers: { "content-type": "application/json", ...headers },
      body: JSON.stringify(body),
    });
  const res = await call({ "x-region": REGION }).catch(() => null);
  return res && res.status < 500 ? res : call({});
}

/** Checks a search request body; returns the body to forward or an error string. */
export function validate(body) {
  const { query, kinds, limit } = body ?? {};
  if (typeof query !== "string" || !query.trim() || query.length > MAX_QUERY) {
    return `query must be 1-${MAX_QUERY} characters`;
  }
  if (kinds !== undefined && !(Array.isArray(kinds) && kinds.length && kinds.every((k) => KINDS.includes(k)))) {
    return 'kinds must be a non-empty list of "quran" and "hadith"';
  }
  if (limit !== undefined && !(Number.isInteger(limit) && limit >= 1 && limit <= 10)) {
    return "limit must be an integer 1-10";
  }
  return { query: query.trim(), kinds, limit };
}

export function OPTIONS() {
  return new Response(null, {
    headers: {
      "access-control-allow-origin": "*",
      "access-control-allow-methods": "POST",
      "access-control-allow-headers": "content-type",
    },
  });
}

export async function POST(request) {
  let body;
  try {
    body = validate(await request.json());
  } catch {
    return json({ error: "invalid JSON" }, 400);
  }
  if (typeof body === "string") return json({ error: body }, 400);

  try {
    const res = await askPeaceApi(body);
    // Pass peace-api's status and body through (429 rate_limited / daily_limit included).
    return json(await res.json(), res.status);
  } catch (err) {
    console.error("[search]", err instanceof Error ? err.message : err);
    return json({ error: "search_unavailable" }, 503);
  }
}
