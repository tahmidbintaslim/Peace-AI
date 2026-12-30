// The verse map: 6,236 dots, one for every verse of the Quran, from 1:1 in the
// middle to 114:6 at the rim. Neighbouring surahs alternate in tone. The verses
// closest to a question light up in gold. It draws only while something moves.
(function () {
  var canvas = document.getElementById('map');
  var ctx = canvas && canvas.getContext && canvas.getContext('2d');
  if (!ctx) return;
  var tip = document.getElementById('map-tip');
  var calm = matchMedia('(prefers-reduced-motion: reduce)');
  var GOLDEN = Math.PI * (3 - Math.sqrt(5));
  var dots = [], index = {};
  SURAHS.forEach(function (surah, s) {
    for (var a = 1; a <= surah[2]; a++) {
      index[(s + 1) + ':' + a] = dots.length;
      dots.push({ s: s + 1, a: a });
    }
  });
  dots.forEach(function (d, i) {
    d.r = Math.sqrt((i + 0.5) / dots.length);
    d.x = d.r * Math.cos(i * GOLDEN);
    d.y = d.r * Math.sin(i * GOLDEN);
  });

  var size = 0, radius = 0, lit = [], hover = null, seen = false;
  var born = 0;       // when the dots started opening out
  var ripple = null;  // { from, loop } while a search runs, and once after it
  var frame = 0;

  function px(d, open) { return size / 2 + d.x * radius * (open || 1); }
  function py(d, open) { return size / 2 + d.y * radius * (open || 1); }
  function ask() { if (!frame && seen) frame = requestAnimationFrame(draw); }

  function draw(now) {
    frame = 0;
    var bloom = calm.matches ? 1 : Math.min(1, (now - born) / 1400);
    var open = 1 - Math.pow(1 - bloom, 4);
    var band = -1;
    if (ripple) {
      var t = (now - ripple.from) / 1100;
      if (t >= 1 && ripple.loop) { ripple.from = now; t = 0; }
      if (t >= 1) ripple = null; else band = t * 1.1;
    }
    var dot = Math.max(0.8, radius / 230);
    ctx.clearRect(0, 0, size, size);
    ['rgba(126,196,181,0.42)', 'rgba(170,228,214,0.8)', '#FFFFFF'].forEach(function (color, tone) {
      ctx.fillStyle = color;
      ctx.beginPath();
      dots.forEach(function (d) {
        if (tone !== (band >= 0 && Math.abs(d.r - band) < 0.05 ? 2 : d.s % 2)) return;
        ctx.rect(px(d, open) - dot, py(d, open) - dot, dot * 2, dot * 2);
      });
      ctx.fill();
    });
    if (!(ripple && ripple.loop)) lit.concat(hover || []).forEach(function (d) {
      if (band >= 0 && d.r > band) return;
      gold(px(d, open), py(d, open), 12, 'rgba(236,208,140,0.25)');
      gold(px(d, open), py(d, open), 5, '#ECD08C');
    });
    if (bloom < 1 || ripple) ask();
  }

  function gold(x, y, r, color) {
    ctx.fillStyle = color;
    ctx.beginPath();
    ctx.arc(x, y, r, 0, 6.2832);
    ctx.fill();
  }

  function resize() {
    var next = canvas.clientWidth;
    if (!next || next === size) return;
    size = next;
    radius = size / 2 - 14;
    var dpr = Math.min(window.devicePixelRatio || 1, 2);
    canvas.width = canvas.height = Math.round(size * dpr);
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    point(null);
    ask();
  }

  function nearest(event) {
    var box = canvas.getBoundingClientRect();
    var x = event.clientX - box.left, y = event.clientY - box.top, best = null, dist = 400;
    dots.forEach(function (d) {
      var dx = px(d) - x, dy = py(d) - y, dd = dx * dx + dy * dy;
      // A lit verse is easier to hit than the plain ones around it.
      if (lit.indexOf(d) >= 0) dd /= 9;
      if (dd < dist) { dist = dd; best = d; }
    });
    return best;
  }

  function point(d) {
    if (d === hover) return;
    hover = d;
    tip.hidden = !d;
    if (d) {
      tip.textContent = window.verseName(d.s, d.a);
      tip.href = 'https://quran.com/' + d.s + '/' + d.a;
      var half = tip.offsetWidth / 2;
      tip.style.left = Math.max(half, Math.min(size - half, px(d))) + 'px';
      tip.style.top = Math.max(0, py(d) - 56) + 'px';
    }
    ask();
  }

  canvas.addEventListener('pointermove', function (e) { if (e.pointerType === 'mouse') point(nearest(e)); });
  canvas.parentNode.addEventListener('pointerleave', function (e) { if (e.pointerType === 'mouse') point(null); });
  // A mouse already shows the name, so a click opens the verse. A touch shows
  // the name first, and the name is the link.
  canvas.addEventListener('click', function (e) {
    var d = nearest(e);
    if (d && d === hover && e.pointerType === 'mouse') window.open(tip.href, '_blank', 'noopener');
    else point(d);
  });
  calm.addEventListener('change', ask);
  new ResizeObserver(resize).observe(canvas);
  new IntersectionObserver(function (entries, me) {
    if (!entries[0].isIntersecting) return;
    me.disconnect();
    seen = true;
    born = performance.now();
    if (!calm.matches && !ripple) ripple = { from: born + 500, loop: false };
    ask();
  }, { threshold: 0.3 }).observe(canvas);

  window.VerseMap = {
    /** Rings run outwards until light() is called. */
    search: function () { if (!calm.matches) ripple = { from: performance.now(), loop: true }; ask(); },
    /** Lights verses given as "2:263". */
    light: function (refs) {
      lit = refs.map(function (r) { return dots[index[r]]; }).filter(Boolean);
      if (ripple) ripple.loop = false;
      point(null);
      ask();
    }
  };
})();
