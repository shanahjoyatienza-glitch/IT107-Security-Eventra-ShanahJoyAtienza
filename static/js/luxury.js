/* ==========================================================================
   EVENTRA -- Luxury auth interaction layer
   Particles + cursor light + 3D card tilt + parallax spheres.
   Loaded only on login / register. Safe no-op on unsupported browsers.
   ========================================================================== */
(function () {
  'use strict';

  var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var coarse = window.matchMedia && window.matchMedia('(pointer: coarse)').matches;

  /* ---- Mouse state shared by cursor light, tilt and parallax ------------- */
  var pointer = { x: window.innerWidth / 2, y: window.innerHeight / 2 };
  var smooth = { x: pointer.x, y: pointer.y };
  var hasPointer = false;

  window.addEventListener('mousemove', function (e) {
    pointer.x = e.clientX;
    pointer.y = e.clientY;
    if (!hasPointer) {
      hasPointer = true;
      smooth.x = pointer.x;
      smooth.y = pointer.y;
      var glow = document.querySelector('.lux-cursor');
      if (glow) { glow.classList.add('is-on'); }
    }
  }, { passive: true });

  window.addEventListener('mouseout', function (e) {
    if (!e.relatedTarget) {
      var glow = document.querySelector('.lux-cursor');
      if (glow) { glow.classList.remove('is-on'); }
    }
  }, { passive: true });

  /* ---- Cursor-following light + parallax --------------------------------- */
  var glowNode = document.querySelector('.lux-cursor');
  var sphereA = document.querySelector('.lux-sphere--a');
  var sphereB = document.querySelector('.lux-sphere--b');
  var grid = document.querySelector('.lux-grid');

  function renderPointerEffects() {
    smooth.x += (pointer.x - smooth.x) * 0.12;
    smooth.y += (pointer.y - smooth.y) * 0.12;

    if (glowNode) {
      glowNode.style.transform = 'translate3d(' + smooth.x + 'px,' + smooth.y + 'px,0)';
    }
    var nx = (smooth.x / window.innerWidth) - 0.5;
    var ny = (smooth.y / window.innerHeight) - 0.5;
    if (sphereA) { sphereA.style.marginLeft = (nx * -22).toFixed(1) + 'px'; sphereA.style.marginTop = (ny * -18).toFixed(1) + 'px'; }
    if (sphereB) { sphereB.style.marginLeft = (nx * 30).toFixed(1) + 'px'; sphereB.style.marginTop = (ny * 24).toFixed(1) + 'px'; }
    if (grid) { grid.style.setProperty('--grid-shift', (ny * 18).toFixed(1) + 'px'); }
    requestAnimationFrame(renderPointerEffects);
  }
  if (!reduceMotion && !coarse) { requestAnimationFrame(renderPointerEffects); }

  /* ---- 3D perspective tilt on the auth card ------------------------------ */
  var tiltNode = document.querySelector('.lux-tilt');
  if (tiltNode && !reduceMotion && !coarse) {
    var tiltFrame = null;
    tiltNode.addEventListener('mousemove', function (e) {
      if (tiltFrame) { return; }
      tiltFrame = requestAnimationFrame(function () {
        tiltFrame = null;
        var box = tiltNode.getBoundingClientRect();
        var px = (e.clientX - box.left) / box.width - 0.5;
        var py = (e.clientY - box.top) / box.height - 0.5;
        tiltNode.style.setProperty('--tilt-y', (px * 7).toFixed(2) + 'deg');
        tiltNode.style.setProperty('--tilt-x', (py * -6).toFixed(2) + 'deg');
      });
    }, { passive: true });
    tiltNode.addEventListener('mouseleave', function () {
      tiltNode.style.setProperty('--tilt-y', '0deg');
      tiltNode.style.setProperty('--tilt-x', '0deg');
    }, { passive: true });
  }

  /* ---- Ambient particles -------------------------------------------------- */
  var canvas = document.querySelector('.lux-particles');
  if (canvas && !reduceMotion) {
    var ctx = canvas.getContext('2d');
    var particles = [];
    var width = 0;
    var height = 0;
    var dpr = 1;
    var rafId = null;
    var paused = false;

    function resize() {
      dpr = Math.min(window.devicePixelRatio || 1, 2);
      width = window.innerWidth;
      height = window.innerHeight;
      canvas.width = Math.floor(width * dpr);
      canvas.height = Math.floor(height * dpr);
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);

      var target = Math.min(72, Math.max(24, Math.floor((width * height) / 22000)));
      particles = [];
      for (var i = 0; i < target; i++) {
        particles.push({
          x: Math.random() * width,
          y: Math.random() * height,
          r: Math.random() * 1.5 + 0.35,
          vy: -(Math.random() * 0.22 + 0.06),
          vx: (Math.random() - 0.5) * 0.12,
          a: Math.random() * 0.5 + 0.18,
          gold: Math.random() > 0.45,
          phase: Math.random() * Math.PI * 2
        });
      }
    }

    function draw() {
      ctx.clearRect(0, 0, width, height);
      var t = Date.now() * 0.001;
      for (var i = 0; i < particles.length; i++) {
        var p = particles[i];
        p.y += p.vy;
        p.x += p.vx + Math.sin(t + p.phase) * 0.06;
        if (p.y < -8) { p.y = height + 8; p.x = Math.random() * width; }
        if (p.x < -8) { p.x = width + 8; }
        if (p.x > width + 8) { p.x = -8; }

        var alpha = p.a * (0.65 + 0.35 * Math.sin(t * 1.4 + p.phase));
        ctx.beginPath();
        ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
        ctx.fillStyle = p.gold
          ? 'rgba(247, 215, 116, ' + alpha.toFixed(3) + ')'
          : 'rgba(140, 200, 255, ' + (alpha * 0.7).toFixed(3) + ')';
        ctx.fill();
      }
      rafId = requestAnimationFrame(draw);
    }

    function start() { if (!paused && !rafId) { rafId = requestAnimationFrame(draw); } }
    function stop() { if (rafId) { cancelAnimationFrame(rafId); rafId = null; } }

    resize();
    start();

    var resizeTimer = null;
    window.addEventListener('resize', function () {
      clearTimeout(resizeTimer);
      resizeTimer = setTimeout(resize, 180);
    }, { passive: true });

    document.addEventListener('visibilitychange', function () {
      if (document.hidden) { paused = true; stop(); }
      else { paused = false; start(); }
    });
  }
})();
