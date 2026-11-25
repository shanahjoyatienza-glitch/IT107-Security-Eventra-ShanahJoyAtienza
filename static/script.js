/* Eventra -- complete single-file JavaScript (security + dashboard), matched to app.py.
   Replace the old static/script.js with this file. */

/* Eventra -- browser-side validation. The server repeats every one of these checks. */
(function () {
  'use strict';

  function el(id) { return document.getElementById(id); }
  function setError(name, message) {
    var target = el('err-' + name);
    if (target) { target.textContent = message || ''; }
  }
  function value(name) {
    var scope = (registerForm && !registerForm.classList.contains('hidden')) ? registerForm : document;
    var node = scope.querySelector
      ? scope.querySelector('[name="' + name + '"]')
      : scope.getElementsByName(name)[0];
    return node ? (node.value || '').trim() : '';
  }

  /* ---- Tabs ------------------------------------------------------------ */
  var loginTab = el('loginTab');
  var registerTab = el('registerTab');
  var loginForm = el('loginForm');
  var registerForm = el('registerForm');

  function showLogin() {
    if (loginTab) { loginTab.classList.add('active'); }
    if (registerTab) { registerTab.classList.remove('active'); }
    if (loginForm) { loginForm.classList.remove('hidden'); }
    if (registerForm) { registerForm.classList.add('hidden'); }
  }
  function showRegister() {
    if (registerTab) { registerTab.classList.add('active'); }
    if (loginTab) { loginTab.classList.remove('active'); }
    if (registerForm) { registerForm.classList.remove('hidden'); }
    if (loginForm) { loginForm.classList.add('hidden'); }
  }
  if (loginTab) { loginTab.addEventListener('click', showLogin); }
  if (registerTab) { registerTab.addEventListener('click', showRegister); }
  var switchLogin = el('switchToLogin');
  var switchRegister = el('switchToRegister');
  if (switchLogin) {
    switchLogin.addEventListener('click', function (e) { e.preventDefault(); showLogin(); });
  }
  if (switchRegister) {
    switchRegister.addEventListener('click', function (e) { e.preventDefault(); showRegister(); });
  }
  if (/[?&]tab=register/.test(window.location.search)) { showRegister(); }

  /* ---- Show / hide password -------------------------------------------- */
  var showBtn = el('showPassword');
  if (showBtn) {
    showBtn.addEventListener('click', function () {
      var field = el('login_password');
      if (field) {
        field.type = field.type === 'password' ? 'text' : 'password';
        showBtn.textContent = field.type === 'password' ? 'Show' : 'Hide';
      }
    });
  }

  /* ---- CAPTCHA refresh (image mode) ------------------------------------- */
  document.querySelectorAll('.captcha-refresh').forEach(function (button) {
    button.addEventListener('click', function () {
      var image = button.parentElement.querySelector('.captcha-image');
      if (image) {
        image.src = button.dataset.captchaBase + '?v=' + Date.now();
        var input = button.closest('.field').querySelector('input[name="captcha_text"]');
        if (input) { input.value = ''; input.focus(); }
      }
    });
  });

  /* ---- Password strength ------------------------------------------------ */
  function strengthOf(pass) {
    if (pass.length < 8 || pass.length > 64 || !/[A-Za-z]/.test(pass) || !/\d/.test(pass)) {
      return 'Weak';
    }
    return (pass.length >= 12 || /[^A-Za-z0-9]/.test(pass)) ? 'Strong' : 'Medium';
  }
  function bindStrength(passwordId) {
    var input = el(passwordId);
    if (!input) { return; }
    input.addEventListener('input', function () {
      var level = strengthOf(input.value || '');
      var label = el('strengthLabel');
      var fill = el('strengthFill');
      if (label) { label.textContent = level; }
      if (fill) { fill.className = 'strength-fill ' + level.toLowerCase(); }
    });
  }
  bindStrength('password');
  bindStrength('newPassword');

  /* ---- Age from birthdate ---------------------------------------------- */
  var birth = el('birthdate');
  var ageField = el('age');
  if (birth && ageField) {
    var updateAge = function () {
      if (!birth.value) { ageField.value = ''; return; }
      var born = new Date(birth.value + 'T00:00:00');
      if (isNaN(born.getTime())) { ageField.value = ''; return; }
      var today = new Date();
      var years = today.getFullYear() - born.getFullYear();
      if ((today.getMonth() < born.getMonth()) ||
          (today.getMonth() === born.getMonth() && today.getDate() < born.getDate())) { years--; }
      ageField.value = years < 0 ? '' : years;
    };
    birth.addEventListener('change', updateAge);
    updateAge();
  }

  /* ---- Username taken? -------------------------------------------------- */
  var usernameField = registerForm ? registerForm.querySelector('[name="username"]') : null;
  var usernameStatus = el('usernameStatus');
  var pendingRequest = null;
  if (usernameField && usernameStatus) {
    usernameField.addEventListener('input', function () {
      if (pendingRequest) { clearTimeout(pendingRequest); }
      var name = usernameField.value.trim();
      if (!name) { usernameStatus.textContent = ''; return; }
      pendingRequest = setTimeout(function () {
        fetch('/api/username-check?username=' + encodeURIComponent(name), { credentials: 'same-origin' })
          .then(function (r) { return r.json(); })
          .then(function (data) {
            if (usernameField.value.trim() !== name) { return; }
            usernameStatus.textContent = data.taken ? 'This username is already taken.'
              : (data.valid ? 'Username is available.' : 'Username must be 8-16 letters and digits, starting with a letter.');
          })
          .catch(function () { usernameStatus.textContent = ''; });
      }, 300);
    });
  }

  /* ---- Name rules (same messages as the server) ------------------------ */
  function validateName(raw, label, required) {
    var s = (raw || '').trim();
    if (!s) { return required ? label + ' is required.' : ''; }
    if (s.length > 20) { return label + ' must be 20 characters or fewer.'; }
    if (/\d/.test(s)) { return 'Numbers are not allowed in ' + label + '.'; }
    if (/[^A-Za-z ]/.test(s)) { return 'Special characters are not allowed in ' + label + '.'; }
    if (s.indexOf('  ') !== -1) { return 'Double space is not allowed.'; }
    if (/([A-Za-z])\1\1/i.test(s)) { return 'Three consecutive identical letters are not allowed.'; }
    var letters = s.replace(/[^A-Za-z]/g, '');
    if (letters && s === s.toUpperCase()) { return 'Do not use all capital letters.'; }
    if (s[0] === s[0].toLowerCase()) { return 'First letter of your name must be capital.'; }
    if (s.length < 2) { return label + ' must be at least 2 characters.'; }
    var parts = s.split(' ');
    for (var i = 0; i < parts.length; i++) {
      var word = parts[i];
      if (word[0] !== word[0].toUpperCase() || word.slice(1) !== word.slice(1).toLowerCase()) {
        return label + ' must be in Title Case (e.g. Juan Carlo).';
      }
    }
    return '';
  }
  function titlePlace(raw, label) {
    var s = (raw || '').trim();
    if (!s) { return label + ' is required.'; }
    if (s.length < 2 || s.length > 50) { return label + ' must be 2 to 50 characters.'; }
    if (!/^[A-Za-z]+(?: [A-Za-z]+)*$/.test(s)) { return label + ' may contain letters and spaces only.'; }
    var titled = s.replace(/\b[a-z]/g, function (c) { return c.toUpperCase(); });
    if (s !== titled) { return label + ' must be in Title Case.'; }
    return '';
  }

  /* ---- Registration validation ----------------------------------------- */
  if (registerForm) {
    registerForm.addEventListener('submit', function (e) {
      var errors = {};
      function check(name, message) { if (message) { errors[name] = message; } }

      check('id_number', /^\d{4}-\d{4}$/.test(value('id_number')) ? '' : 'ID Number must follow the format xxxx-xxxx.');
      check('first_name', validateName(value('first_name'), 'First Name', true));
      check('middle_name', validateName(value('middle_name'), 'Middle Name', false));
      check('last_name', validateName(value('last_name'), 'Family Name', true));
      var ext = value('name_extension');
      if (ext && ['Jr.', 'Sr.', 'Other'].indexOf(ext) === -1) { check('name_extension', 'Please select a valid name extension.'); }
      if (ext === 'Other' && ['I', 'II', 'III', 'IV', 'IX', 'X'].indexOf(value('extension_other')) === -1) {
        check('extension_other', 'Please enter a valid extension (I, II, III, IV, IX or X).');
      }

      var bday = value('birthdate');
      if (!bday) { check('birthdate', 'Birthdate is required.'); }
      else {
        var born = new Date(bday + 'T00:00:00');
        var now = new Date();
        if (isNaN(born.getTime())) { check('birthdate', 'Please enter a valid birthdate.'); }
        else if (born > now) { check('birthdate', 'Birthdate cannot be in the future.'); }
        else {
          var age = now.getFullYear() - born.getFullYear();
          if (now.getMonth() < born.getMonth() || (now.getMonth() === born.getMonth() && now.getDate() < born.getDate())) { age--; }
          if (age < 18) { check('birthdate', 'You must be at least 18 years old to register.'); }
        }
      }

      var purok = value('purok');
      if (!purok) { check('purok', 'Purok / Street is required.'); }
      else if (purok.length < 3 || purok.length > 50 || !/^[A-Za-z0-9]+(?: [A-Za-z0-9]+)*$/.test(purok)) {
        check('purok', 'Purok / Street must be 3-50 letters, digits and single spaces.');
      }
      check('barangay', titlePlace(value('barangay'), 'Barangay'));
      check('city', titlePlace(value('city'), 'Municipality / City'));
      check('province', titlePlace(value('province'), 'Province'));
      check('country', titlePlace(value('country'), 'Country'));
      check('zip', /^\d{4}$/.test(value('zip')) ? '' : 'ZIP Code must be exactly 4 digits.');

      var email = value('email');
      if (!email) { check('email', 'Email is required.'); }
      else if (email.length > 100 || !/^[^@\s]+@[^@\s]+\.[A-Za-z]{2,}$/.test(email)) {
        check('email', 'Please enter a valid email address.');
      }
      var user = value('username');
      if (!/^[A-Za-z][A-Za-z0-9]{7,15}$/.test(user)) {
        check('username', 'Username must be 8 to 16 characters, start with a letter, and use letters and digits only.');
      }
      var pass = registerForm.querySelector('[name="password"]');
      var confirm = registerForm.querySelector('[name="confirm_password"]');
      if (!pass || !pass.value || !confirm || !confirm.value) { check('password', 'Password and Re-enter Password are required.'); }
      else if (pass.value !== confirm.value) { check('confirm_password', 'Passwords do not match.'); }
      else if (strengthOf(pass.value) === 'Weak') {
        check('password', 'Password must be at least 8 characters and include a letter and a number.');
      }

      for (var i = 1; i <= 3; i++) {
        if (!value('security_q' + i)) { check('security_q' + i, 'Please choose a valid security question.'); }
        var answer = value('security_a' + i);
        if (answer.length < 2 || answer.length > 50 || !/^[A-Za-z]+(?: [A-Za-z]+)*$/.test(answer)) {
          check('security_a' + i, 'Answer must be 2-50 characters, letters and spaces only, with no double spaces.');
        }
      }

      var ticketTypes = ['General Admission', 'VIP', 'Student'];
      if (ticketTypes.indexOf(value('ticket_type')) === -1) { check('ticket_type', 'Please select a valid ticket type.'); }
      var eventDate = value('event_date');
      var eventObj = eventDate ? new Date(eventDate + 'T00:00:00') : null;
      var todayStart = new Date(); todayStart.setHours(0, 0, 0, 0);
      if (!eventDate || isNaN(eventObj.getTime()) || eventObj < todayStart) {
        check('event_date', 'Event Date must be a valid date and cannot be in the past.');
      }
      check('ticket_reference', /^\d{4}-\d{4}$/.test(value('ticket_reference')) ? '' : 'Ticket Reference must follow the format xxxx-xxxx.');
      var special = value('special_requests');
      if (special && (special.length > 200 || !/^[A-Za-z0-9 ,.]+$/.test(special))) {
        check('special_requests', 'Special Requests may contain letters, digits, spaces, commas and periods only (200 characters or fewer).');
      }
      var consent = document.getElementsByName('privacy_consent')[0];
      if (!consent || !consent.checked) { check('privacy_consent', 'You must agree to the Privacy Notice to register.'); }

      Object.keys(errors).forEach(function (name) { setError(name, errors[name]); });
      if (Object.keys(errors).length) {
        e.preventDefault();
        var first = el('err-' + Object.keys(errors)[0]);
        if (first) { first.scrollIntoView({ block: 'center' }); }
      }
    });
  }

  /* ---- Login validation ------------------------------------------------- */
  if (loginForm) {
    loginForm.addEventListener('submit', function (e) {
      var bad = false;
      if (!value('username')) { setError('login-username', 'Username is required.'); bad = true; }
      else { setError('login-username', ''); }
      var p = loginForm.querySelector('[name="password"]');
      if (!p || !p.value) { setError('login-password', 'Password is required.'); bad = true; }
      else { setError('login-password', ''); }
      if (bad) { e.preventDefault(); }
    });
  }

  /* ---- Reset password validation ---------------------------------------- */
  var resetForm = el('resetForm');
  if (resetForm) {
    resetForm.addEventListener('submit', function (e) {
      var pass = el('newPassword');
      var confirm = el('newConfirm');
      if (!pass || !confirm) { return; }
      if (pass.value !== confirm.value) {
        setError('confirm_password', 'Passwords do not match.');
        e.preventDefault();
      } else if (strengthOf(pass.value) === 'Weak') {
        setError('confirm_password', 'Password must be at least 8 characters and include a letter and a number.');
        e.preventDefault();
      } else { setError('confirm_password', ''); }
    });
  }

  /* ---- Lockout countdown ------------------------------------------------- */
  var banner = el('lockoutBanner');
  if (banner) {
    var remaining = parseInt(banner.dataset.remaining || '0', 10);
    var secondsNode = el('lockoutSeconds');
    var submit = el('loginSubmit');
    var tick = setInterval(function () {
      remaining--;
      if (remaining <= 0) {
        clearInterval(tick);
        banner.remove();
        if (submit) { submit.disabled = false; }
        return;
      }
      if (secondsNode) { secondsNode.textContent = remaining; }
    }, 1000);
  }

  /* ---- OTP resend cooldown ---------------------------------------------- */
  var resend = el('resendButton');
  if (resend) {
    var left = parseInt(resend.dataset.cooldown || '0', 10);
    var label = el('resendCountdown');
    resend.disabled = true;
    var resendTick = setInterval(function () {
      if (label) { label.textContent = '(' + left + 's)'; }
      left--;
      if (left < 0) {
        clearInterval(resendTick);
        resend.disabled = false;
        if (label) { label.textContent = ''; }
      }
    }, 1000);
  }

  /* ---- Idle timeout: warn one minute early, then log out ---------------- */
  var idleSeconds = parseInt(document.body.dataset.idleSeconds || '480', 10);
  var authenticated = document.body.dataset.authenticated === '1';
  var lastActivity = Date.now();
  var idleTimer = setInterval(function () {
    if (!authenticated) { return; }
    var idle = (Date.now() - lastActivity) / 1000;
    var warning = el('idleWarning');
    if (idle >= idleSeconds) {
      clearInterval(idleTimer);
      window.location.href = '/logout';
    } else if (idle >= idleSeconds - 60 && !warning) {
      warning = document.createElement('div');
      warning.id = 'idleWarning';
      warning.className = 'lockout-banner';
      warning.textContent = 'Your session will expire in one minute due to inactivity.';
      var main = document.querySelector('.site-main');
      if (main) { main.insertBefore(warning, main.firstChild); }
    }
  }, 1000);
  ['mousemove', 'keydown', 'click'].forEach(function (eventName) {
    document.addEventListener(eventName, function () {
      lastActivity = Date.now();
      var warning = el('idleWarning');
      if (warning) { warning.remove(); }
    }, { passive: true });
  });

  /* ---- Auto-hide flash messages ----------------------------------------- */
  document.querySelectorAll('.flash').forEach(function (node) {
    setTimeout(function () {
      node.classList.add('flash-fading');
      setTimeout(function () { node.remove(); }, 400);
    }, 4500);
  });
})();


/* Eventra -- read-only monitoring dashboard: chart, refresh, safe DOM updates. */
(function () {
  'use strict';
  var state = document.getElementById('dashboardState');
  if (!state) { return; }

  function parse() {
    try { return JSON.parse(state.dataset.payload); } catch (e) { return null; }
  }
  var current = parse();
  if (!current) { return; }

  var summaryMap = {
    success: 'sumSuccess', failed: 'sumFailed', locked: 'sumLocked',
    ips: 'sumIps', otpSent: 'sumOtpSent', otpFailed: 'sumOtpFailed', alerts: 'sumAlerts'
  };

  function updateSummary(data) {
    var s = data.summary;
    var values = {
      success: s.login_success, failed: s.login_failed, locked: s.accounts_locked,
      ips: s.ips_blocked, otpSent: s.otp_sent, otpFailed: s.otp_failed, alerts: s.alerts
    };
    Object.keys(summaryMap).forEach(function (key) {
      var node = document.getElementById(summaryMap[key]);
      if (node) { node.textContent = values[key]; }
    });
  }

  function drawChart(data) {
    var canvas = document.getElementById('failChart');
    if (!canvas || !canvas.getContext) { return; }
    var ctx = canvas.getContext('2d');
    var w = canvas.width;
    var h = canvas.height;
    var pad = 34;
    ctx.clearRect(0, 0, w, h);
    ctx.fillStyle = '#0b1220';
    ctx.fillRect(0, 0, w, h);

    var series = data.chart || [];
    var maximum = 1;
    series.forEach(function (item) { if (item.count > maximum) { maximum = item.count; } });
    var plotWidth = w - pad * 2;
    var plotHeight = h - pad * 2;
    var slot = plotWidth / series.length;
    var barWidth = Math.max(3, slot * 0.62);

    ctx.strokeStyle = '#1e293b';
    ctx.fillStyle = '#94a3b8';
    ctx.font = '11px Segoe UI, Arial';
    for (var line = 0; line <= 4; line++) {
      var y = pad + plotHeight - (plotHeight * line / 4);
      ctx.beginPath(); ctx.moveTo(pad, y); ctx.lineTo(w - pad, y); ctx.stroke();
      ctx.fillText(String(Math.round(maximum * line / 4)), 4, y + 4);
    }

    series.forEach(function (item, index) {
      var height = (item.count / maximum) * plotHeight;
      var x = pad + slot * index + (slot - barWidth) / 2;
      var y = pad + plotHeight - height;
      ctx.fillStyle = '#3b82f6';
      ctx.fillRect(x, y, barWidth, height);
      if (index % 4 === 0) {
        ctx.fillStyle = '#94a3b8';
        ctx.fillText(item.hour, x - 6, h - 10);
      }
    });
  }

  /* Every value is inserted with textContent -- attacker-supplied log rows
     can never become markup or script in the administrator's browser. */
  function fillTable(tableId, columns, rows) {
    var table = document.getElementById(tableId);
    if (!table) { return; }
    var body = table.tBodies[0];
    if (!body) { return; }
    while (body.firstChild) { body.removeChild(body.firstChild); }
    rows.forEach(function (row) {
      var tr = document.createElement('tr');
      columns.forEach(function (column) {
        var td = document.createElement('td');
        td.textContent = row[column] === null || row[column] === undefined ? '' : String(row[column]);
        tr.appendChild(td);
      });
      body.appendChild(tr);
    });
  }

  function apply(data) {
    updateSummary(data);
    drawChart(data);
    fillTable('ipTable', ['ip', 'count', 'blocked'], data.top_ips.map(function (r) {
      return { ip: r.ip, count: r.count, blocked: r.blocked ? 'Yes' : 'No' };
    }));
    fillTable('flagTable', ['pattern', 'target', 'details', 'flag_date'], data.flags);
    fillTable('eventTable', ['id', 'created_at', 'event_type', 'username_typed',
      'user_id', 'ip_address', 'details', 'user_agent'], data.events);
    current = data;
  }

  apply(current);

  function refresh() {
    var query = window.location.search || '';
    fetch(state.dataset.endpoint + query, { credentials: 'same-origin', cache: 'no-store' })
      .then(function (response) { return response.ok ? response.json() : null; })
      .then(function (data) {
        if (data && !data.error) { apply(data); }
        else if (data && data.error) { window.location.href = '/admin/login'; }
      })
      .catch(function () { /* offline -- leave the last good view in place */ });
  }
  setInterval(refresh, 60000);
})();

/* Eventra -- browser-side validation. The server repeats every one of these checks. */
(function () {
  'use strict';

  function el(id) { return document.getElementById(id); }
  function setError(name, message) {
    var target = el('err-' + name);
    if (target) { target.textContent = message || ''; }
  }
  function value(name) {
    var scope = (registerForm && !registerForm.classList.contains('hidden')) ? registerForm : document;
    var node = scope.querySelector
      ? scope.querySelector('[name="' + name + '"]')
      : scope.getElementsByName(name)[0];
    return node ? (node.value || '').trim() : '';
  }

  /* ---- Tabs ------------------------------------------------------------ */
  var loginTab = el('loginTab');
  var registerTab = el('registerTab');
  var loginForm = el('loginForm');
  var registerForm = el('registerForm');

  function showLogin() {
    if (loginTab) { loginTab.classList.add('active'); }
    if (registerTab) { registerTab.classList.remove('active'); }
    if (loginForm) { loginForm.classList.remove('hidden'); }
    if (registerForm) { registerForm.classList.add('hidden'); }
  }
  function showRegister() {
    if (registerTab) { registerTab.classList.add('active'); }
    if (loginTab) { loginTab.classList.remove('active'); }
    if (registerForm) { registerForm.classList.remove('hidden'); }
    if (loginForm) { loginForm.classList.add('hidden'); }
  }
  if (loginTab) { loginTab.addEventListener('click', showLogin); }
  if (registerTab) { registerTab.addEventListener('click', showRegister); }
  var switchLogin = el('switchToLogin');
  var switchRegister = el('switchToRegister');
  if (switchLogin) {
    switchLogin.addEventListener('click', function (e) { e.preventDefault(); showLogin(); });
  }
  if (switchRegister) {
    switchRegister.addEventListener('click', function (e) { e.preventDefault(); showRegister(); });
  }
  if (/[?&]tab=register/.test(window.location.search)) { showRegister(); }

  /* ---- Show / hide password -------------------------------------------- */
  var showBtn = el('showPassword');
  if (showBtn) {
    showBtn.addEventListener('click', function () {
      var field = el('login_password');
      if (field) {
        field.type = field.type === 'password' ? 'text' : 'password';
        showBtn.textContent = field.type === 'password' ? 'Show' : 'Hide';
      }
    });
  }

  /* ---- CAPTCHA refresh (image mode) ------------------------------------- */
  document.querySelectorAll('.captcha-refresh').forEach(function (button) {
    button.addEventListener('click', function () {
      var image = button.parentElement.querySelector('.captcha-image');
      if (image) {
        image.src = button.dataset.captchaBase + '?v=' + Date.now();
        var input = button.closest('.field').querySelector('input[name="captcha_text"]');
        if (input) { input.value = ''; input.focus(); }
      }
    });
  });

  /* ---- Password strength ------------------------------------------------ */
  function strengthOf(pass) {
    if (pass.length < 8 || pass.length > 64 || !/[A-Za-z]/.test(pass) || !/\d/.test(pass)) {
      return 'Weak';
    }
    return (pass.length >= 12 || /[^A-Za-z0-9]/.test(pass)) ? 'Strong' : 'Medium';
  }
  function bindStrength(passwordId) {
    var input = el(passwordId);
    if (!input) { return; }
    input.addEventListener('input', function () {
      var level = strengthOf(input.value || '');
      var label = el('strengthLabel');
      var fill = el('strengthFill');
      if (label) { label.textContent = level; }
      if (fill) { fill.className = 'strength-fill ' + level.toLowerCase(); }
    });
  }
  bindStrength('password');
  bindStrength('newPassword');

  /* ---- Age from birthdate ---------------------------------------------- */
  var birth = el('birthdate');
  var ageField = el('age');
  if (birth && ageField) {
    var updateAge = function () {
      if (!birth.value) { ageField.value = ''; return; }
      var born = new Date(birth.value + 'T00:00:00');
      if (isNaN(born.getTime())) { ageField.value = ''; return; }
      var today = new Date();
      var years = today.getFullYear() - born.getFullYear();
      if ((today.getMonth() < born.getMonth()) ||
          (today.getMonth() === born.getMonth() && today.getDate() < born.getDate())) { years--; }
      ageField.value = years < 0 ? '' : years;
    };
    birth.addEventListener('change', updateAge);
    updateAge();
  }

  /* ---- Username taken? -------------------------------------------------- */
  var usernameField = registerForm ? registerForm.querySelector('[name="username"]') : null;
  var usernameStatus = el('usernameStatus');
  var pendingRequest = null;
  if (usernameField && usernameStatus) {
    usernameField.addEventListener('input', function () {
      if (pendingRequest) { clearTimeout(pendingRequest); }
      var name = usernameField.value.trim();
      if (!name) { usernameStatus.textContent = ''; return; }
      pendingRequest = setTimeout(function () {
        fetch('/api/username-check?username=' + encodeURIComponent(name), { credentials: 'same-origin' })
          .then(function (r) { return r.json(); })
          .then(function (data) {
            if (usernameField.value.trim() !== name) { return; }
            usernameStatus.textContent = data.taken ? 'This username is already taken.'
              : (data.valid ? 'Username is available.' : 'Username must be 8-16 letters and digits, starting with a letter.');
          })
          .catch(function () { usernameStatus.textContent = ''; });
      }, 300);
    });
  }

  /* ---- Name rules (same messages as the server) ------------------------ */
  function validateName(raw, label, required) {
    var s = (raw || '').trim();
    if (!s) { return required ? label + ' is required.' : ''; }
    if (s.length > 20) { return label + ' must be 20 characters or fewer.'; }
    if (/\d/.test(s)) { return 'Numbers are not allowed in ' + label + '.'; }
    if (/[^A-Za-z ]/.test(s)) { return 'Special characters are not allowed in ' + label + '.'; }
    if (s.indexOf('  ') !== -1) { return 'Double space is not allowed.'; }
    if (/([A-Za-z])\1\1/i.test(s)) { return 'Three consecutive identical letters are not allowed.'; }
    var letters = s.replace(/[^A-Za-z]/g, '');
    if (letters && s === s.toUpperCase()) { return 'Do not use all capital letters.'; }
    if (s[0] === s[0].toLowerCase()) { return 'First letter of your name must be capital.'; }
    if (s.length < 2) { return label + ' must be at least 2 characters.'; }
    var parts = s.split(' ');
    for (var i = 0; i < parts.length; i++) {
      var word = parts[i];
      if (word[0] !== word[0].toUpperCase() || word.slice(1) !== word.slice(1).toLowerCase()) {
        return label + ' must be in Title Case (e.g. Juan Carlo).';
      }
    }
    return '';
  }
  function titlePlace(raw, label) {
    var s = (raw || '').trim();
    if (!s) { return label + ' is required.'; }
    if (s.length < 2 || s.length > 50) { return label + ' must be 2 to 50 characters.'; }
    if (!/^[A-Za-z]+(?: [A-Za-z]+)*$/.test(s)) { return label + ' may contain letters and spaces only.'; }
    var titled = s.replace(/\b[a-z]/g, function (c) { return c.toUpperCase(); });
    if (s !== titled) { return label + ' must be in Title Case.'; }
    return '';
  }

  /* ---- Registration validation ----------------------------------------- */
  if (registerForm) {
    registerForm.addEventListener('submit', function (e) {
      var errors = {};
      function check(name, message) { if (message) { errors[name] = message; } }

      check('id_number', /^\d{4}-\d{4}$/.test(value('id_number')) ? '' : 'ID Number must follow the format xxxx-xxxx.');
      check('first_name', validateName(value('first_name'), 'First Name', true));
      check('middle_name', validateName(value('middle_name'), 'Middle Name', false));
      check('last_name', validateName(value('last_name'), 'Family Name', true));
      var ext = value('name_extension');
      if (ext && ['Jr.', 'Sr.', 'Other'].indexOf(ext) === -1) { check('name_extension', 'Please select a valid name extension.'); }
      if (ext === 'Other' && ['I', 'II', 'III', 'IV', 'IX', 'X'].indexOf(value('extension_other')) === -1) {
        check('extension_other', 'Please enter a valid extension (I, II, III, IV, IX or X).');
      }

      var bday = value('birthdate');
      if (!bday) { check('birthdate', 'Birthdate is required.'); }
      else {
        var born = new Date(bday + 'T00:00:00');
        var now = new Date();
        if (isNaN(born.getTime())) { check('birthdate', 'Please enter a valid birthdate.'); }
        else if (born > now) { check('birthdate', 'Birthdate cannot be in the future.'); }
        else {
          var age = now.getFullYear() - born.getFullYear();
          if (now.getMonth() < born.getMonth() || (now.getMonth() === born.getMonth() && now.getDate() < born.getDate())) { age--; }
          if (age < 18) { check('birthdate', 'You must be at least 18 years old to register.'); }
        }
      }

      var purok = value('purok');
      if (!purok) { check('purok', 'Purok / Street is required.'); }
      else if (purok.length < 3 || purok.length > 50 || !/^[A-Za-z0-9]+(?: [A-Za-z0-9]+)*$/.test(purok)) {
        check('purok', 'Purok / Street must be 3-50 letters, digits and single spaces.');
      }
      check('barangay', titlePlace(value('barangay'), 'Barangay'));
      check('city', titlePlace(value('city'), 'Municipality / City'));
      check('province', titlePlace(value('province'), 'Province'));
      check('country', titlePlace(value('country'), 'Country'));
      check('zip', /^\d{4}$/.test(value('zip')) ? '' : 'ZIP Code must be exactly 4 digits.');

      var email = value('email');
      if (!email) { check('email', 'Email is required.'); }
      else if (email.length > 100 || !/^[^@\s]+@[^@\s]+\.[A-Za-z]{2,}$/.test(email)) {
        check('email', 'Please enter a valid email address.');
      }
      var user = value('username');
      if (!/^[A-Za-z][A-Za-z0-9]{7,15}$/.test(user)) {
        check('username', 'Username must be 8 to 16 characters, start with a letter, and use letters and digits only.');
      }
      var pass = registerForm.querySelector('[name="password"]');
      var confirm = registerForm.querySelector('[name="confirm_password"]');
      if (!pass || !pass.value || !confirm || !confirm.value) { check('password', 'Password and Re-enter Password are required.'); }
      else if (pass.value !== confirm.value) { check('confirm_password', 'Passwords do not match.'); }
      else if (strengthOf(pass.value) === 'Weak') {
        check('password', 'Password must be at least 8 characters and include a letter and a number.');
      }

      for (var i = 1; i <= 3; i++) {
        if (!value('security_q' + i)) { check('security_q' + i, 'Please choose a valid security question.'); }
        var answer = value('security_a' + i);
        if (answer.length < 2 || answer.length > 50 || !/^[A-Za-z]+(?: [A-Za-z]+)*$/.test(answer)) {
          check('security_a' + i, 'Answer must be 2-50 characters, letters and spaces only, with no double spaces.');
        }
      }

      var ticketTypes = ['General Admission', 'VIP', 'Student'];
      if (ticketTypes.indexOf(value('ticket_type')) === -1) { check('ticket_type', 'Please select a valid ticket type.'); }
      var eventDate = value('event_date');
      var eventObj = eventDate ? new Date(eventDate + 'T00:00:00') : null;
      var todayStart = new Date(); todayStart.setHours(0, 0, 0, 0);
      if (!eventDate || isNaN(eventObj.getTime()) || eventObj < todayStart) {
        check('event_date', 'Event Date must be a valid date and cannot be in the past.');
      }
      check('ticket_reference', /^\d{4}-\d{4}$/.test(value('ticket_reference')) ? '' : 'Ticket Reference must follow the format xxxx-xxxx.');
      var special = value('special_requests');
      if (special && (special.length > 200 || !/^[A-Za-z0-9 ,.]+$/.test(special))) {
        check('special_requests', 'Special Requests may contain letters, digits, spaces, commas and periods only (200 characters or fewer).');
      }
      var consent = document.getElementsByName('privacy_consent')[0];
      if (!consent || !consent.checked) { check('privacy_consent', 'You must agree to the Privacy Notice to register.'); }

      Object.keys(errors).forEach(function (name) { setError(name, errors[name]); });
      if (Object.keys(errors).length) {
        e.preventDefault();
        var first = el('err-' + Object.keys(errors)[0]);
        if (first) { first.scrollIntoView({ block: 'center' }); }
      }
    });
  }

  /* ---- Login validation ------------------------------------------------- */
  if (loginForm) {
    loginForm.addEventListener('submit', function (e) {
      var bad = false;
      if (!value('username')) { setError('login-username', 'Username is required.'); bad = true; }
      else { setError('login-username', ''); }
      var p = loginForm.querySelector('[name="password"]');
      if (!p || !p.value) { setError('login-password', 'Password is required.'); bad = true; }
      else { setError('login-password', ''); }
      if (bad) { e.preventDefault(); }
    });
  }

  /* ---- Reset password validation ---------------------------------------- */
  var resetForm = el('resetForm');
  if (resetForm) {
    resetForm.addEventListener('submit', function (e) {
      var pass = el('newPassword');
      var confirm = el('newConfirm');
      if (!pass || !confirm) { return; }
      if (pass.value !== confirm.value) {
        setError('confirm_password', 'Passwords do not match.');
        e.preventDefault();
      } else if (strengthOf(pass.value) === 'Weak') {
        setError('confirm_password', 'Password must be at least 8 characters and include a letter and a number.');
        e.preventDefault();
      } else { setError('confirm_password', ''); }
    });
  }

  /* ---- Lockout countdown ------------------------------------------------- */
  var banner = el('lockoutBanner');
  if (banner) {
    var remaining = parseInt(banner.dataset.remaining || '0', 10);
    var secondsNode = el('lockoutSeconds');
    var submit = el('loginSubmit');
    var tick = setInterval(function () {
      remaining--;
      if (remaining <= 0) {
        clearInterval(tick);
        banner.remove();
        if (submit) { submit.disabled = false; }
        return;
      }
      if (secondsNode) { secondsNode.textContent = remaining; }
    }, 1000);
  }

  /* ---- OTP resend cooldown ---------------------------------------------- */
  var resend = el('resendButton');
  if (resend) {
    var left = parseInt(resend.dataset.cooldown || '0', 10);
    var label = el('resendCountdown');
    resend.disabled = true;
    var resendTick = setInterval(function () {
      if (label) { label.textContent = '(' + left + 's)'; }
      left--;
      if (left < 0) {
        clearInterval(resendTick);
        resend.disabled = false;
        if (label) { label.textContent = ''; }
      }
    }, 1000);
  }

  /* ---- Idle timeout: warn one minute early, then log out ---------------- */
  var idleSeconds = parseInt(document.body.dataset.idleSeconds || '480', 10);
  var authenticated = document.body.dataset.authenticated === '1';
  var lastActivity = Date.now();
  var idleTimer = setInterval(function () {
    if (!authenticated) { return; }
    var idle = (Date.now() - lastActivity) / 1000;
    var warning = el('idleWarning');
    if (idle >= idleSeconds) {
      clearInterval(idleTimer);
      window.location.href = '/logout';
    } else if (idle >= idleSeconds - 60 && !warning) {
      warning = document.createElement('div');
      warning.id = 'idleWarning';
      warning.className = 'lockout-banner';
      warning.textContent = 'Your session will expire in one minute due to inactivity.';
      var main = document.querySelector('.site-main');
      if (main) { main.insertBefore(warning, main.firstChild); }
    }
  }, 1000);
  ['mousemove', 'keydown', 'click'].forEach(function (eventName) {
    document.addEventListener(eventName, function () {
      lastActivity = Date.now();
      var warning = el('idleWarning');
      if (warning) { warning.remove(); }
    }, { passive: true });
  });

  /* ---- Auto-hide flash messages ----------------------------------------- */
  document.querySelectorAll('.flash').forEach(function (node) {
    setTimeout(function () {
      node.classList.add('flash-fading');
      setTimeout(function () { node.remove(); }, 400);
    }, 4500);
  });
})();


/* Eventra -- read-only monitoring dashboard: chart, refresh, safe DOM updates. */
(function () {
  'use strict';
  var state = document.getElementById('dashboardState');
  if (!state) { return; }

  function parse() {
    try { return JSON.parse(state.dataset.payload); } catch (e) { return null; }
  }
  var current = parse();
  if (!current) { return; }

  var summaryMap = {
    success: 'sumSuccess', failed: 'sumFailed', locked: 'sumLocked',
    ips: 'sumIps', otpSent: 'sumOtpSent', otpFailed: 'sumOtpFailed', alerts: 'sumAlerts'
  };

  function updateSummary(data) {
    var s = data.summary;
    var values = {
      success: s.login_success, failed: s.login_failed, locked: s.accounts_locked,
      ips: s.ips_blocked, otpSent: s.otp_sent, otpFailed: s.otp_failed, alerts: s.alerts
    };
    Object.keys(summaryMap).forEach(function (key) {
      var node = document.getElementById(summaryMap[key]);
      if (node) { node.textContent = values[key]; }
    });
  }

  function drawChart(data) {
    var canvas = document.getElementById('failChart');
    if (!canvas || !canvas.getContext) { return; }
    var ctx = canvas.getContext('2d');
    var w = canvas.width;
    var h = canvas.height;
    var pad = 34;
    ctx.clearRect(0, 0, w, h);
    ctx.fillStyle = '#0b1220';
    ctx.fillRect(0, 0, w, h);

    var series = data.chart || [];
    var maximum = 1;
    series.forEach(function (item) { if (item.count > maximum) { maximum = item.count; } });
    var plotWidth = w - pad * 2;
    var plotHeight = h - pad * 2;
    var slot = plotWidth / series.length;
    var barWidth = Math.max(3, slot * 0.62);

    ctx.strokeStyle = '#1e293b';
    ctx.fillStyle = '#94a3b8';
    ctx.font = '11px Segoe UI, Arial';
    for (var line = 0; line <= 4; line++) {
      var y = pad + plotHeight - (plotHeight * line / 4);
      ctx.beginPath(); ctx.moveTo(pad, y); ctx.lineTo(w - pad, y); ctx.stroke();
      ctx.fillText(String(Math.round(maximum * line / 4)), 4, y + 4);
    }

    series.forEach(function (item, index) {
      var height = (item.count / maximum) * plotHeight;
      var x = pad + slot * index + (slot - barWidth) / 2;
      var y = pad + plotHeight - height;
      ctx.fillStyle = '#3b82f6';
      ctx.fillRect(x, y, barWidth, height);
      if (index % 4 === 0) {
        ctx.fillStyle = '#94a3b8';
        ctx.fillText(item.hour, x - 6, h - 10);
      }
    });
  }

  /* Every value is inserted with textContent -- attacker-supplied log rows
     can never become markup or script in the administrator's browser. */
  function fillTable(tableId, columns, rows) {
    var table = document.getElementById(tableId);
    if (!table) { return; }
    var body = table.tBodies[0];
    if (!body) { return; }
    while (body.firstChild) { body.removeChild(body.firstChild); }
    rows.forEach(function (row) {
      var tr = document.createElement('tr');
      columns.forEach(function (column) {
        var td = document.createElement('td');
        td.textContent = row[column] === null || row[column] === undefined ? '' : String(row[column]);
        tr.appendChild(td);
      });
      body.appendChild(tr);
    });
  }

  function apply(data) {
    updateSummary(data);
    drawChart(data);
    fillTable('ipTable', ['ip', 'count', 'blocked'], data.top_ips.map(function (r) {
      return { ip: r.ip, count: r.count, blocked: r.blocked ? 'Yes' : 'No' };
    }));
    fillTable('flagTable', ['pattern', 'target', 'details', 'flag_date'], data.flags);
    fillTable('eventTable', ['id', 'created_at', 'event_type', 'username_typed',
      'user_id', 'ip_address', 'details', 'user_agent'], data.events);
    current = data;
  }

  apply(current);

  function refresh() {
    var query = window.location.search || '';
    fetch(state.dataset.endpoint + query, { credentials: 'same-origin', cache: 'no-store' })
      .then(function (response) { return response.ok ? response.json() : null; })
      .then(function (data) {
        if (data && !data.error) { apply(data); }
        else if (data && data.error) { window.location.href = '/admin/login'; }
      })
      .catch(function () { /* offline -- leave the last good view in place */ });
  }
  setInterval(refresh, 60000);
})();
