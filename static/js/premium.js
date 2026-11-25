/* ==========================================================================
   EVENTRA -- Premium motion controller
   Works alongside security.js and luxury.js. Never blocks form submission.
   ========================================================================== */
(function () {
  'use strict';

  var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var coarse = window.matchMedia && window.matchMedia('(pointer: coarse)').matches;
  var root = document.documentElement;

  /* ------------------------------------------------------------------------
     Login resort parallax (subtle, pointer-driven)
     ------------------------------------------------------------------------ */
  var resortLayers = document.querySelectorAll('.lux-resort-layer');
  if (resortLayers.length && !reduce && !coarse) {
    var resortFrame = null;
    window.addEventListener('mousemove', function (e) {
      if (resortFrame) { return; }
      resortFrame = requestAnimationFrame(function () {
        resortFrame = null;
        var nx = (e.clientX / window.innerWidth - 0.5) * 2;
        var ny = (e.clientY / window.innerHeight - 0.5) * 2;
        resortLayers.forEach(function (layer) {
          layer.style.setProperty('--lux-resort-x', (nx * -10).toFixed(1) + 'px');
          layer.style.setProperty('--lux-resort-y', (ny * -7).toFixed(1) + 'px');
        });
      });
    }, { passive: true });
  }

  /* ------------------------------------------------------------------------
     Dashboard motion
     ------------------------------------------------------------------------ */
  if (document.querySelector('.ud-layout')) {
    document.body.classList.add('pm-dashboard');

    var targets = Array.prototype.slice.call(document.querySelectorAll(
      '.ud-hero, .ud-side .info-card, .ud-summary, .ud-section-head, .venue-card'
    ));

    if (!reduce && 'IntersectionObserver' in window) {
      root.classList.add('js-premium');

      targets.forEach(function (node, index) {
        node.classList.add('premium-reveal');
        var delay = node.classList.contains('venue-card')
          ? (index % 6) * 55
          : Math.min(index * 45, 220);
        node.style.setProperty('--pm-delay', delay + 'ms');
      });

      var observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-visible');
            observer.unobserve(entry.target);
          }
        });
      }, { threshold: 0.08, rootMargin: '0px 0px -40px 0px' });

      targets.forEach(function (node) { observer.observe(node); });
    }

    /* Hero parallax */
    var hero = document.querySelector('.ud-hero');
    if (hero && !reduce && !coarse) {
      var heroFrame = null;
      hero.addEventListener('mousemove', function (e) {
        if (heroFrame) { return; }
        heroFrame = requestAnimationFrame(function () {
          heroFrame = null;
          var box = hero.getBoundingClientRect();
          var nx = ((e.clientX - box.left) / box.width - 0.5) * 2;
          var ny = ((e.clientY - box.top) / box.height - 0.5) * 2;
          hero.style.setProperty('--ud-parallax-x', (nx * 8).toFixed(1) + 'px');
          hero.style.setProperty('--ud-parallax-y', (ny * 6).toFixed(1) + 'px');
        });
      }, { passive: true });
      hero.addEventListener('mouseleave', function () {
        hero.style.setProperty('--ud-parallax-x', '0px');
        hero.style.setProperty('--ud-parallax-y', '0px');
      }, { passive: true });
    }

    /* Animate the selected price + summary glow when a venue changes */
    function celebrateSelection() {
      var price = document.getElementById('udSummaryPrice');
      var summary = document.getElementById('udSummary');
      if (price) {
        price.classList.remove('is-bump');
        void price.offsetWidth;
        price.classList.add('is-bump');
      }
      if (summary) {
        summary.classList.remove('pm-select-flash');
        void summary.offsetWidth;
        summary.classList.add('pm-select-flash');
      }
    }

    document.querySelectorAll('input[name="venue"]').forEach(function (input) {
      input.addEventListener('change', celebrateSelection, { passive: true });
    });
  }

  /* ------------------------------------------------------------------------
     Admin monitoring dashboard reveals
     ------------------------------------------------------------------------ */
  if (document.getElementById('dashboardState')) {
    var adminTargets = Array.prototype.slice.call(document.querySelectorAll(
      '.admin-hero, .admin-panel, .summary-card'
    ));

    if (!reduce && 'IntersectionObserver' in window) {
      root.classList.add('js-premium');

      adminTargets.forEach(function (node, index) {
        node.classList.add('premium-reveal');
        node.style.setProperty('--pm-delay', Math.min(index * 35, 240) + 'ms');
      });

      var adminObserver = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-visible');
            adminObserver.unobserve(entry.target);
          }
        });
      }, { threshold: 0.06, rootMargin: '0px 0px -30px 0px' });

      adminTargets.forEach(function (node) { adminObserver.observe(node); });
    }
  }

  /* ------------------------------------------------------------------------
     One-time approval / rejection toast
     ------------------------------------------------------------------------ */
  var toast = document.getElementById('venueToast');
  if (toast) {
    var closeToast = document.getElementById('venueToastClose');
    function hideToast() { toast.classList.add('is-hidden'); }
    if (closeToast) { closeToast.addEventListener('click', hideToast, { passive: true }); }
    setTimeout(hideToast, 8000);
  }
})();
