// Language switch and copy buttons, shared by the home and developer pages.
// Bangla is in the HTML; English lives here. No dependencies.
(function () {
  var en = {
    title: 'Peace AI: Quran verses and hadith, each with its source',
    skip: 'Skip to content', navLabel: 'Sections of the site', langLabel: 'Language',
    navHow: 'How it works', navCompare: 'Compare', navLimits: 'Limits', navBuild: 'Developers', open: 'Open the app',
    heroEyebrow: 'Quran and hadith · every text with its source',
    heroTitle: 'Ask a question, read the verse and hadith with their source',
    heroLead: 'Write it in your own words. You get the texts closest in meaning.',
    askLabel: 'Your question', askPlaceholder: 'The reward for patience', askGo: 'Search',
    try1: 'How do I stay patient in hardship?', try2: 'Duty towards parents', try3: 'Does Allah forgive if I repent?',
    kindLabel: 'Where to search', quran: 'Quran', hadith: 'Hadith',
    answerNote: 'Texts found by meaning, not a ruling. For a ruling, ask a scholar.', answerApp: 'Open in the app', answerClose: 'Clear search',
    factVersesLabel: 'Quran verses', factVerses: '6,236', factHadithLabel: 'Hadith', factHadith: '36,189',
    tickFree: 'Free', tickAds: 'No ads', tickTrack: 'No tracking', tickOpen: 'Open source',
    shotAlt: 'Peace AI app screenshot: a question and the closest verses, each with its source',
    pillsLabel: 'App screens', pillAsk: 'Question', pillHadith: 'Hadith', pillSaved: 'Saved', pillSettings: 'Settings',
    howEyebrow: 'How it works', howTitle: 'Three steps',
    step1: 'Step 1', step1Title: 'Write your question', step1Body: 'In Bangla or English. You do not need the exact words.',
    step2: 'Step 2', step2Title: 'It is matched by meaning', step2Body: 'An AI model only finds the texts. It writes nothing itself.',
    step3: 'Step 3', step3Title: 'Read, check and save', step3Body: 'Verses open on Quran.com. Save or share any text.',
    mapTitle: 'Every dot is a verse', mapBody: 'All 6,236 of them, Al-Faatiha in the middle and An-Naas at the rim. The gold ones are closest to this question:',
    mapHint: 'Tap a dot to see which verse it is',
    showsEyebrow: 'What you see', showsTitle: 'The actual text, with its source',
    f1Tag: 'Source', f1Title: 'Nothing without a source',
    f1a: 'Verses: surah and verse number, with a link to Quran.com', f1b: 'Hadith: the book and its number', f1c: 'If nothing is close, it says so',
    v1Ref: 'Al-Ma’aarij 70:5', v1: 'So be patient with gracious patience.',
    v2Ref: 'Al-Baqara 2:153', v2: 'O you who have believed, seek help through patience and prayer. Indeed, Allah is with the patient.',
    f2Tag: 'Save', f2Title: 'Keep it, share it, read at night',
    f2a: 'Saved texts stay on your device', f2b: 'Copy or share with the source', f2c: 'Light and dark themes',
    shotDarkAlt: 'Peace AI app screenshot in the dark theme',
    compareEyebrow: 'Compare', compareTitle: 'Which one, and when', compareSub: 'Peace AI is not the best at everything.', pickLabel: 'Compare with',
    cQuran: 'Quran', cHadith: 'Hadith', cHadith0: '36,189', cHadith2: '7,563 in Bukhari alone', cHadith3: 'Over 50,000',
    cHow: 'Search by meaning', cHow1: 'By topic or word', cHow2: 'By word', cHow3: 'By word or number',
    cGrade: 'Hadith grades', cGrade0: 'If the source has one', cTafsir: 'Tafsir and recitation', cWhen: 'Best when you',
    cWhen0: 'have a question, but do not know the verse', cWhen1: 'read or listen to a whole surah', cWhen2: 'check one hadith and its grade', cWhen3: 'read hadith books offline',
    yes: 'Yes', no: 'No', na: 'Not applicable',
    compareNote: 'From their own websites and app pages, 28-29 December 2026. Names and icons belong to their owners.',
    honestEyebrow: 'Openly', honestTitle: 'What it is, and what it is not', isTitle: 'What it does', notTitle: 'What it does not',
    is1: 'The whole Quran and 36,189 hadith', is2: 'Bangla and English', is3: 'No account, ads or tracking', is4: 'Open code, MIT licence',
    not1: 'It gives no rulings. Ask a scholar', not2: 'No scholar has reviewed the texts. Check them with the source', not3: 'Many hadith have no grade in the source', not4: 'Offline, it only matches words in a small set',
    openTitle: 'Open source, open to everyone', openBody: 'Read the code, run it yourself, tell us what is wrong.',
    openGithub: 'View on GitHub', openGuide: 'How to contribute',
    c1Title: 'Report a mistake', c1Body: 'In a verse, a translation or a source.', c1Link: 'Open an issue',
    c2Title: 'Put it on your site', c2Body: 'One line for a search box, one click for your AI assistant.', c2Link: 'Developer page',
    c3Title: 'What comes next', c3Body: 'Review by scholars. Not done yet.', c3Link: 'Read the plan',
    footTag: 'Quran verses and hadith, with their source.', footLabel: 'Footer', footApp: 'App', footProject: 'Project', footSibling: 'By the same maker',
    footSource: 'Source code', footReport: 'Report a problem', footLicense: 'MIT licence', privacy: 'Privacy', footRamadan: 'Ramadan Planner',
    footTexts: 'Quran translations: Saheeh International (English) and Muhiuddin Khan (Bengali), from Tanzil. Hadith: hadith-api, public domain.',
    footFonts: 'Fonts: Anek Bangla and Amiri (SIL Open Font License).',

    devTitle: 'Peace AI for developers: AI assistants, website and API',
    devEyebrow: 'For developers', devH1: 'Add Peace AI to your tools', devLead: 'Free, with no key and no account.',
    oneTitle: 'One click', oneSub: 'Your AI assistant can then fetch the actual texts with their sources.',
    addClaude: 'Add to Claude', addCursor: 'Add to Cursor', addCode: 'Add to VS Code',
    termTitle: 'In the terminal', termSub: 'Paste one line and run it.',
    otherTitle: 'Any other MCP app', otherSub: 'Give it this address.',
    siteTitle: 'A search box on your website', siteSub: 'Paste this line where the box should appear.', siteTry: 'Try it here',
    apiTitle: 'API', apiSub: 'Send a question, get the texts as JSON.',
    apiLimit: 'Limits: 20 searches a minute from one address, 5,000 a day for everyone together.', apiDocs: 'Full guide on GitHub',
    copy: 'Copy', copied: 'Copied'
  };
  var root = document.documentElement;
  var bn = { copied: 'কপি হয়েছে' };
  bn[root.dataset.title] = document.title;
  var texts = document.querySelectorAll('[data-i]');
  var attrs = document.querySelectorAll('[data-i-attr]');
  texts.forEach(function (el) { bn[el.dataset.i] = el.textContent; });
  attrs.forEach(function (el) {
    var pair = el.dataset.iAttr.split(':');
    bn[pair[1]] = el.getAttribute(pair[0]);
  });
  function dict() { return root.lang === 'en' ? en : bn; }

  function setLang(next) {
    root.lang = next;
    texts.forEach(function (el) { el.textContent = dict()[el.dataset.i]; });
    attrs.forEach(function (el) {
      var pair = el.dataset.iAttr.split(':');
      el.setAttribute(pair[0], dict()[pair[1]]);
    });
    document.title = dict()[root.dataset.title];
    document.querySelectorAll('.seg [data-lang]').forEach(function (b) {
      b.setAttribute('aria-pressed', String(b.dataset.lang === next));
    });
    document.querySelectorAll('[data-app]').forEach(function (a) { a.href = '/app/?lang=' + next; });
    try { localStorage.setItem('lang', next); } catch (e) { /* private mode */ }
    document.dispatchEvent(new Event('langchange'));
  }

  document.querySelectorAll('.seg [data-lang]').forEach(function (b) {
    b.addEventListener('click', function () {
      setLang(b.dataset.lang);
      var url = new URL(location.href);
      if (url.searchParams.has('lang')) { url.searchParams.set('lang', b.dataset.lang); history.replaceState(null, '', url); }
    });
  });

  document.querySelectorAll('[data-copy]').forEach(function (b) {
    b.addEventListener('click', function () {
      navigator.clipboard.writeText(b.parentNode.querySelector('code').textContent).then(function () {
        b.textContent = dict().copied;
        setTimeout(function () { b.textContent = dict().copy; }, 1800);
      }, function () { /* the line stays selectable by hand */ });
    });
  });

  window.Lang = {
    /** Call once the page's own scripts are listening for "langchange". */
    start: function () {
      var first = new URLSearchParams(location.search).get('lang');
      try { first = first || localStorage.getItem('lang'); } catch (e) { /* private mode */ }
      setLang(first === 'en' ? 'en' : 'bn');
    }
  };
})();
