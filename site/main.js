// The home page: live search, verse map, app screens and comparison picker.
(function () {
  // Called directly, not through this site's /api/search: the search limit is
  // per visitor address, and a proxy would make every visitor share one.
  var SEARCH = 'https://nbsbfhtsnitkchclxlwx.supabase.co/functions/v1/peace-api?forceFunctionRegion=ap-northeast-2';

  // Lines the page only shows while it is used.
  var live = {
    bn: {
      busy: 'খোঁজা হচ্ছে…', slow: 'একটু বেশি সময় লাগছে, এখনো খোঁজা হচ্ছে…',
      none: 'কাছাকাছি কোনো লেখা পাওয়া যায়নি। প্রশ্নটি অন্যভাবে লিখে দেখুন।',
      noHadith: 'আমাদের ছোট হাদিস সংগ্রহে কাছাকাছি কিছু পাওয়া যায়নি। Sunnah.com-এ আরও অনেক হাদিস আছে।',
      fast: 'এক মিনিটে অনেকবার খোঁজা হয়েছে। একটু পরে আবার চেষ্টা করুন।',
      daily: 'আজকের খোঁজার সীমা শেষ। কাল আবার চেষ্টা করুন, অথবা অ্যাপে শব্দ দিয়ে খুঁজুন।',
      offline: 'ইন্টারনেট নেই। সংযোগ ফিরলে আবার চেষ্টা করুন।',
      fail: 'এখন খোঁজা যাচ্ছে না। একটু পরে আবার চেষ্টা করুন।',
      retry: 'আবার চেষ্টা করুন', more: 'আরও দেখুন', full: 'পুরোটা পড়ুন', onQuran: 'Quran.com-এ খুলুন',
      grade: 'মান: ', noGrade: 'মান উৎসে দেওয়া নেই', english: 'বাংলা অনুবাদ নেই, ইংরেজি দেখানো হলো',
      found: function (n, kind) { return kind === 'quran' ? n + 'টি আয়াত, সবচেয়ে কাছেরটি আগে' : n + 'টি হাদিস, সবচেয়ে কাছেরটি আগে'; }
    },
    en: {
      busy: 'Searching…', slow: 'This is taking longer than usual, still searching…',
      none: 'No text is close enough. Try asking it another way.',
      noHadith: 'Nothing close in our small hadith collection. Sunnah.com has many more.',
      fast: 'Too many searches in one minute. Try again shortly.',
      daily: 'Today’s search limit is used up. Try again tomorrow, or search by words in the app.',
      offline: 'You are offline. Try again when the connection is back.',
      fail: 'Search is not available right now. Try again shortly.',
      retry: 'Try again', more: 'Show more', full: 'Read the full text', onQuran: 'Open on Quran.com',
      grade: 'Grade: ', noGrade: 'Grade not given in the source', english: 'No English translation; shown in Bangla',
      found: function (n, kind) { return n + (kind === 'quran' ? (n === 1 ? ' verse' : ' verses') : ' hadith') + ', closest first'; }
    }
  };
  // The verses the live search returns for the example question on the map.
  var EXAMPLE = {
    bn: ['70:5', '18:68', '8:46', '16:127', '73:10', '74:7', '2:45', '70:20', '2:153', '26:204'],
    en: ['70:5', '8:46', '16:127', '2:153', '74:7', '52:16', '11:115', '94:6', '94:5', '16:126']
  };

  var $ = function (id) { return document.getElementById(id); };
  var root = document.documentElement;
  var map = window.VerseMap || { search: function () {}, light: function () {} };
  var hero = $('top'), form = $('ask'), input = $('q'), answer = $('answer'), heading = $('answer-title');
  var status = $('answer-status'), list = $('results'), foot = $('answer-foot');
  var state = { query: '', kind: 'quran', cache: {}, run: 0, all: false };

  function lang() { return root.lang === 'en' ? 'en' : 'bn'; }
  function t() { return live[lang()]; }
  function digits(text) {
    return lang() === 'en' ? String(text) : String(text).replace(/[0-9]/g, function (n) { return '০১২৩৪৫৬৭৮৯'[n]; });
  }
  window.verseName = function (surah, ayah) {
    return SURAHS[surah - 1][lang() === 'en' ? 0 : 1] + ' ' + digits(surah + ':' + ayah);
  };

  /** Puts a question and its closest verses on the map: the visitor's own, or the example. */
  function light(query, refs) {
    $('map-q').textContent = query;
    map.light(refs);
    var links = $('map-refs');
    links.textContent = '';
    refs.slice(0, 5).forEach(function (ref) {
      var at = ref.split(':');
      var li = el('li');
      li.appendChild(el('a', '', window.verseName(at[0], at[1]), { href: 'https://quran.com/' + at[0] + '/' + at[1], target: '_blank', rel: 'noopener' }));
      links.appendChild(li);
    });
  }
  function example() { light(document.querySelector('#tries button').textContent, EXAMPLE[lang()]); }

  // ---- Search ----

  function el(tag, cls, text, more) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (text) e.textContent = text; // textContent only: API text is never parsed as HTML
    for (var k in more || {}) e.setAttribute(k, more[k]);
    return e;
  }

  function name(m) {
    if (m.kind !== 'quran') return m.reference;
    var at = m.id.split(':'); // q:2:263
    return window.verseName(at[1], at[2]);
  }

  function item(m) {
    var li = el('li', 'result');
    var top = el('p', 'result-ref', name(m), m.kind === 'hadith' ? { lang: 'en' } : null);
    li.appendChild(top);
    if (m.arabic) li.appendChild(el('p', 'arabic', m.arabic, { lang: 'ar', dir: 'rtl' }));
    var own = lang() === 'en' ? m.english : m.bengali;
    var other = lang() === 'en' ? m.bengali : m.english;
    var body = el('p', 'result-text', own || other, { lang: own ? lang() : lang() === 'en' ? 'bn' : 'en' });
    li.appendChild(body);
    if (!own && other) li.appendChild(el('p', 'small muted', t().english));
    if ((m.arabic || '').length + (own || other || '').length > 700) {
      li.classList.add('is-long');
      var full = el('button', 'link', t().full, { type: 'button' });
      full.addEventListener('click', function () { li.classList.remove('is-long'); full.remove(); });
      li.appendChild(full);
    }
    if (m.kind === 'hadith') li.appendChild(el('p', 'small muted', m.grade ? t().grade + m.grade : t().noGrade));
    else li.appendChild(el('a', 'link', t().onQuran, { href: m.url, target: '_blank', rel: 'noopener' }));
    return li;
  }

  function say(text, retry) {
    status.textContent = text;
    if (retry) {
      var again = el('button', 'link', t().retry, { type: 'button' });
      again.addEventListener('click', search);
      status.appendChild(document.createTextNode(' '));
      status.appendChild(again);
    }
  }

  /** Draws what is known about the current question: waiting, failed or found. */
  function show() {
    var got = state.cache[state.kind + '|' + state.query];
    heading.textContent = state.query;
    answer.hidden = false;
    hero.classList.add('is-asked');
    list.textContent = '';
    foot.hidden = true;
    answer.setAttribute('aria-busy', String(!got));
    document.querySelectorAll('[data-kind]').forEach(function (b) {
      b.setAttribute('aria-pressed', String(b.dataset.kind === state.kind));
    });
    if (!got) {
      say(t().busy);
      for (var i = 0; i < 2; i++) list.appendChild(el('li', 'result ghost', '', { 'aria-hidden': 'true' }));
      return;
    }
    if (state.kind === 'quran') {
      if (got.matches && got.matches.length) light(state.query, got.matches.map(function (m) { return m.id.slice(2); }));
      else example();
    }
    if (got.error) return say(t()[got.error], got.error !== 'daily');
    if (!got.matches.length) return say(state.kind === 'hadith' ? t().noHadith : t().none);
    say(digits(t().found(got.matches.length, state.kind)));
    var visible = state.all ? got.matches : got.matches.slice(0, 3);
    visible.forEach(function (m) { list.appendChild(item(m)); });
    if (visible.length < got.matches.length) {
      var li = el('li', 'result-more');
      var more = el('button', 'btn btn-soft', t().more, { type: 'button' });
      more.addEventListener('click', function () {
        state.all = true;
        show();
        var next = list.children[3].querySelector('a, button');
        if (next) next.focus({ preventScroll: true });
      });
      li.appendChild(more);
      list.appendChild(li);
    }
    $('answer-app').href = '/app/?lang=' + lang() + '&q=' + encodeURIComponent(state.query);
    foot.hidden = false;
  }

  function search() {
    var key = state.kind + '|' + state.query;
    var known = state.cache[key];
    if (known && known.error) delete state.cache[key];
    var run = ++state.run;
    show();
    if (state.cache[key]) return;
    if (state.kind === 'quran') map.search();
    var slow = setTimeout(function () { if (run === state.run) say(t().slow); }, 5000);
    var stop = new AbortController();
    var limit = setTimeout(function () { stop.abort(); }, 25000);
    fetch(SEARCH, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ query: state.query, kinds: [state.kind], limit: 10 }),
      signal: stop.signal
    })
      .then(function (res) {
        return res.json().then(function (body) {
          if (res.ok) return { matches: body.matches };
          return { error: body.error === 'daily_limit' ? 'daily' : res.status === 429 ? 'fast' : 'fail' };
        });
      })
      .catch(function () { return { error: navigator.onLine === false ? 'offline' : 'fail' }; })
      .then(function (got) {
        clearTimeout(slow);
        clearTimeout(limit);
        state.cache[key] = got;
        if (run === state.run) show();
      });
  }

  function title() { if (state.query) document.title = state.query + ' · Peace AI'; }

  function go(query, push) {
    query = query.trim().slice(0, 500);
    if (!query) return;
    state.query = query;
    state.kind = 'quran';
    state.all = false;
    input.value = query;
    title();
    if (push) {
      var url = new URL(location.pathname, location.origin);
      url.searchParams.set('q', query);
      if (lang() === 'en') url.searchParams.set('lang', 'en');
      history.pushState(null, '', url);
    }
    search();
    if (push) {
      heading.focus({ preventScroll: true }); // also closes a phone's keyboard
      form.scrollIntoView({ block: 'start', behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth' });
    }
  }

  function clear() {
    state.query = '';
    state.run++;
    input.value = '';
    answer.hidden = true;
    hero.classList.remove('is-asked');
    example();
    document.title = home;
  }

  $('answer-close').addEventListener('click', function () {
    clear();
    history.pushState(null, '', lang() === 'en' ? '?lang=en' : location.pathname);
    input.focus();
  });
  form.addEventListener('submit', function (e) { e.preventDefault(); go(input.value, true); });
  document.querySelectorAll('#tries button').forEach(function (b) {
    b.addEventListener('click', function () { go(b.textContent, true); });
  });
  document.querySelectorAll('[data-kind]').forEach(function (b) {
    b.addEventListener('click', function () { state.kind = b.dataset.kind; state.all = false; search(); });
  });
  addEventListener('popstate', function () {
    var q = new URLSearchParams(location.search).get('q');
    if (q && q.trim() !== state.query) go(q, false); else if (!q && state.query) clear();
  });

  // ---- App screens, and one rival at a time on a phone ----

  function pressed(buttons, on) { buttons.forEach(function (b) { b.setAttribute('aria-pressed', String(b === on)); }); }

  var shot = $('hero-shot'), pills = document.querySelectorAll('[data-shot]');
  pills.forEach(function (b) {
    b.addEventListener('click', function () {
      pressed(pills, b);
      var next = new Image();
      next.onload = function () {
        if (b.getAttribute('aria-pressed') !== 'true') return;
        shot.src = next.src;
        if (shot.animate && !matchMedia('(prefers-reduced-motion: reduce)').matches) {
          shot.animate([{ opacity: 0.2, transform: 'translateY(10px)' }, { opacity: 1, transform: 'none' }], { duration: 320, easing: 'cubic-bezier(0.2, 0.8, 0.2, 1)' });
        }
      };
      next.src = 'assets/' + b.dataset.shot + '.webp';
    });
  });

  var table = document.querySelector('.compare'), picks = document.querySelectorAll('[data-pick]');
  picks.forEach(function (b) {
    b.addEventListener('click', function () { table.dataset.show = b.dataset.pick; pressed(picks, b); });
  });

  // ---- Start ----

  var home = '';
  document.addEventListener('langchange', function () {
    home = document.title;
    example();
    if (state.query) { title(); show(); }
  });
  Lang.start();
  var asked = new URLSearchParams(location.search).get('q');
  if (asked) go(asked, false);
})();
