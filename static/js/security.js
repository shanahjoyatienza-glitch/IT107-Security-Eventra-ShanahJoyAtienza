/* Eventra -- browser-side validation. The server repeats every one of these checks. */
(function () {
  'use strict';

  if (document.body) { document.body.classList.remove('no-js'); }

  function el(id) { return document.getElementById(id); }
  function setError(name, message) {
    var target = el('err-' + name);
    if (!target) { return; }
    target.textContent = message || '';
    var field = target.closest ? target.closest('.field, .lux-field') : null;
    if (field) {
      field.classList.toggle('has-error', !!message);
      if (message) {
        target.classList.remove('shake');
        void target.offsetWidth;
        target.classList.add('shake');
      }
    }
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
  var tabGroup = document.querySelector('.tabs');

  function animateForm(form) {
    if (!form) { return; }
    form.classList.remove('is-switching');
    void form.offsetWidth;
    form.classList.add('is-switching');
  }
  function showLogin() {
    if (loginTab) { loginTab.classList.add('active'); }
    if (registerTab) { registerTab.classList.remove('active'); }
    if (loginForm) { loginForm.classList.remove('hidden'); }
    if (registerForm) { registerForm.classList.add('hidden'); }
    if (tabGroup) { tabGroup.dataset.active = 'login'; }
    animateForm(loginForm);
  }
  function showRegister() {
    if (registerTab) { registerTab.classList.add('active'); }
    if (loginTab) { loginTab.classList.remove('active'); }
    if (registerForm) { registerForm.classList.remove('hidden'); }
    if (loginForm) { loginForm.classList.add('hidden'); }
    if (tabGroup) { tabGroup.dataset.active = 'register'; }
    animateForm(registerForm);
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
      var wrap = showBtn.closest ? showBtn.closest('.password-wrap') : null;
      var field = (wrap && wrap.querySelector('input[type="password"], input[type="text"]'))
        || el('login_password');
      if (!field) { return; }
      var reveal = field.type === 'password';
      field.type = reveal ? 'text' : 'password';
      showBtn.classList.toggle('is-visible', reveal);
      var label = showBtn.querySelector('.lux-toggle-label');
      if (label) { label.textContent = reveal ? 'HIDE' : 'SHOW'; }
      else { showBtn.textContent = reveal ? 'Hide' : 'Show'; }
      field.focus();
    });
  }

  /* ---- CAPTCHA refresh (image mode) ------------------------------------- */
  document.querySelectorAll('.captcha-refresh').forEach(function (button) {
    button.addEventListener('click', function () {
      var url = button.dataset.captchaRefresh;
      var node = button.parentElement.querySelector('[data-captcha-question]');
      var input = button.closest('.field')
        ? button.closest('.field').querySelector('input[name="captcha_text"]')
        : null;
      if (input) { input.value = ''; input.focus(); }
      if (!url || !node) { return; }
      fetch(url, { credentials: 'same-origin' })
        .then(function (response) { return response.json(); })
        .then(function (data) {
          if (!data.src) { throw new Error('No CAPTCHA image URL'); }
          node.src = data.src + '?t=' + Date.now();
          node.classList.remove('captcha-spin');
          void node.offsetWidth;
          node.classList.add('captcha-spin');
        })
        .catch(function () { window.location.reload(); });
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
      if (!name) {
        usernameStatus.textContent = '';
        usernameStatus.classList.remove('taken', 'available');
        return;
      }
      pendingRequest = setTimeout(function () {
        fetch('/api/username-check?username=' + encodeURIComponent(name), { credentials: 'same-origin' })
          .then(function (r) { return r.json(); })
          .then(function (data) {
            if (usernameField.value.trim() !== name) { return; }
            var taken = !!data.taken;
            var valid = !!data.valid;
            usernameStatus.classList.toggle('taken', taken);
            usernameStatus.classList.toggle('available', !taken && valid);
            usernameStatus.textContent = taken ? 'This username is already taken.'
              : (valid ? 'Username is available.' : 'Username must be 8-16 letters and digits, starting with a letter.');
          })
          .catch(function () {
            usernameStatus.textContent = '';
            usernameStatus.classList.remove('taken', 'available');
          });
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

  /* ---- Registration: real multi-step validation ------------------------- */
  if (registerForm) {
    var stepSections = Array.prototype.slice.call(registerForm.querySelectorAll('.reg-step'));
    var stepInput = el('currentStep');
    var STEP_FIELDS = {
      1: ['id_number', 'birthdate', 'first_name', 'middle_name', 'last_name', 'name_extension', 'extension_other'],
      2: ['purok', 'barangay', 'city', 'province', 'country', 'zip'],
      3: ['email', 'username', 'password', 'confirm_password'],
      4: ['security_q1', 'security_q2', 'security_q3', 'security_a1', 'security_a2', 'security_a3'],
      5: ['ticket_type', 'event_date', 'ticket_reference', 'special_requests', 'privacy_consent', 'captcha-register']
    };

    function currentStep() {
      return parseInt(stepInput ? stepInput.value : '1', 10) || 1;
    }
    function showStep(n) {
      stepSections.forEach(function (section) {
        section.classList.toggle('is-active', parseInt(section.dataset.step, 10) === n);
      });
      if (stepInput) { stepInput.value = String(n); }
      var dots = document.querySelectorAll('.reg-step-dot');
      for (var i = 0; i < dots.length; i++) {
        dots[i].classList.toggle('is-current', i + 1 === n);
        dots[i].classList.toggle('is-done', i + 1 < n);
      }
    }
    function syncQuestionOptions() {
      var selects = [1, 2, 3].map(function (i) {
        return registerForm.querySelector('[name="security_q' + i + '"]');
      });
      var picked = selects.map(function (sel) { return sel ? sel.value : ''; });
      selects.forEach(function (sel, idx) {
        if (!sel) { return; }
        Array.prototype.forEach.call(sel.options, function (option) {
          if (!option.value) { return; }
          option.disabled = picked.some(function (value, other) {
            return other !== idx && value && value === option.value;
          });
        });
      });
    }
    var selectsForQuestions = [1, 2, 3].map(function (i) {
      return registerForm.querySelector('[name="security_q' + i + '"]');
    });
    selectsForQuestions.forEach(function (sel) {
      if (sel) { sel.addEventListener('change', syncQuestionOptions); }
    });

    function collectErrors(step) {
      var errors = {};
      function wanted(s) { return step === 0 || step === s; }
      function check(name, message) { if (message) { errors[name] = message; } }

      if (wanted(1)) {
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
      }

      if (wanted(2)) {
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
      }

      if (wanted(3)) {
        var email = value('email');
        if (!email) { check('email', 'Email is required.'); }
        else if (email.length > 100 || !/^[^@\s]+@[^@\s]+\.[A-Za-z]{2,}$/.test(email)) {
          check('email', 'Please enter a valid email address.');
        }
        if (!/^[A-Za-z][A-Za-z0-9]{7,15}$/.test(value('username'))) {
          check('username', 'Username must be 8 to 16 characters, start with a letter, and use letters and digits only.');
        }
        var pass = registerForm.querySelector('[name="password"]');
        var confirm = registerForm.querySelector('[name="confirm_password"]');
        if (!pass || !pass.value || !confirm || !confirm.value) { check('password', 'Password and Re-enter Password are required.'); }
        else if (pass.value !== confirm.value) { check('confirm_password', 'Passwords do not match.'); }
        else if (strengthOf(pass.value) === 'Weak') {
          check('password', 'Password must be at least 8 characters and include a letter and a number.');
        }
      }

      if (wanted(4)) {
        for (var i = 1; i <= 3; i++) {
          if (!value('security_q' + i)) { check('security_q' + i, 'Please choose a valid security question.'); }
          var answer = value('security_a' + i);
          if (answer.length < 2 || answer.length > 50 || !/^[A-Za-z]+(?: [A-Za-z]+)*$/.test(answer)) {
            check('security_a' + i, 'Answer must be 2-50 characters, letters and spaces only, with no double spaces.');
          }
        }
        var picks = [value('security_q1'), value('security_q2'), value('security_q3')];
        for (var j = 0; j < 3; j++) {
          if (picks[j] && picks.indexOf(picks[j]) !== j) {
            check('security_q' + (j + 1), 'Each security question must be different.');
          }
        }
      }

      if (wanted(5)) {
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
        var consent = registerForm.querySelector('[name="privacy_consent"]');
        if (!consent || !consent.checked) { check('privacy_consent', 'You must agree to the Privacy Notice to register.'); }
        check('captcha-register', value('captcha_text') ? '' : 'Please enter the CAPTCHA characters.');
      }
      return errors;
    }
    function paint(errors) {
      Object.keys(errors).forEach(function (name) { setError(name, errors[name]); });
    }
    function firstStepWithErrors(errors) {
      for (var s = 1; s <= 5; s++) {
        var hit = STEP_FIELDS[s].some(function (key) { return !!errors[key]; });
        if (hit) { return s; }
      }
      return 5;
    }
    function focusFirstError(errors) {
      var step = firstStepWithErrors(errors);
      showStep(step);
      for (var i = 0; i < STEP_FIELDS[step].length; i++) {
        var node = el('err-' + STEP_FIELDS[step][i]);
        if (node && node.textContent) { node.scrollIntoView({ block: 'center' }); break; }
      }
    }

    registerForm.querySelectorAll('.reg-next').forEach(function (button) {
      button.addEventListener('click', function () {
        var errors = collectErrors(currentStep());
        paint(errors);
        if (Object.keys(errors).length) {
          focusFirstError(errors);
          return;
        }
        showStep(parseInt(button.dataset.next, 10));
      });
    });
    registerForm.querySelectorAll('.reg-back').forEach(function (button) {
      button.addEventListener('click', function () {
        showStep(parseInt(button.dataset.back, 10));
      });
    });
    registerForm.addEventListener('submit', function (e) {
      var errors = collectErrors(0);
      paint(errors);
      if (Object.keys(errors).length) {
        e.preventDefault();
        focusFirstError(errors);
      }
    });
    showStep(currentStep());
    syncQuestionOptions();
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

  /* ---- Forgot-password: choose one question, answer it twice ------------- */
  var forgotVerifyForm = el('forgotVerifyForm');
  if (forgotVerifyForm) {
    forgotVerifyForm.addEventListener('submit', function (e) {
      var bad = false;
      var chosen = forgotVerifyForm.querySelector('input[name="security_q"]:checked');
      if (!chosen) {
        setError('security_q', 'Please choose one of your registered questions.');
        bad = true;
      } else { setError('security_q', ''); }
      var answer = forgotVerifyForm.querySelector('[name="security_answer"]');
      var repeat = forgotVerifyForm.querySelector('[name="security_repeat"]');
      if (answer && repeat) {
        if (answer.value.trim() !== repeat.value.trim()) {
          setError('security_repeat', 'Answers do not match.');
          bad = true;
        } else { setError('security_repeat', ''); }
      }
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
        setError('confirm_password', 'Mismatch Password.');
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
    var total = parseInt(banner.dataset.total || remaining, 10) || remaining || 1;
    var secondsNode = el('lockoutSeconds');
    var progress = el('lockoutProgress');
    var loginFields = loginForm
      ? Array.prototype.slice.call(loginForm.querySelectorAll('input, button, select'))
      : [];
    var registerLinks = [el('registerLink'), el('headerRegisterLink')].filter(Boolean);

    function setRegisterLinksDisabled(disabled) {
      registerLinks.forEach(function (link) {
        if (disabled) {
          link.classList.add('is-disabled');
          link.setAttribute('aria-disabled', 'true');
          link.tabIndex = -1;
        } else {
          link.classList.remove('is-disabled');
          link.removeAttribute('aria-disabled');
          link.removeAttribute('tabindex');
        }
      });
    }
    function setFieldsDisabled(disabled) {
      loginFields.forEach(function (field) { field.disabled = disabled; });
      setRegisterLinksDisabled(disabled);
    }
    function updateProgress(seconds) {
      if (progress) {
        progress.style.width = Math.max(0, Math.min(100, (seconds / total) * 100)) + '%';
      }
    }
    /* The form is unusable while the banner says it is locked. */
    setFieldsDisabled(true);
    updateProgress(remaining);
    var tick = setInterval(function () {
      remaining--;
      if (remaining <= 0) {
        clearInterval(tick);
        banner.remove();
        setFieldsDisabled(false);
        return;
      }
      if (secondsNode) { secondsNode.textContent = remaining; }
      updateProgress(remaining);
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
  // For the normal 8-minute timeout warn 60 s early; for a short demo timeout
  // warn halfway through so the banner is still readable.
  var warnAt = idleSeconds > 60 ? idleSeconds - 60 : Math.max(1, Math.floor(idleSeconds / 2));
  var idleTimer = setInterval(function () {
    if (!authenticated) { return; }
    var idle = (Date.now() - lastActivity) / 1000;
    var warning = el('idleWarning');
    if (idle >= idleSeconds) {
      clearInterval(idleTimer);
      window.location.href = '/logout?reason=idle';
    } else if (idle >= warnAt && !warning) {
      warning = document.createElement('div');
      warning.id = 'idleWarning';
      warning.className = 'lockout-banner';
      var left = Math.max(1, Math.ceil(idleSeconds - idle));
      warning.textContent = 'Your session will expire in ' + left +
        (left === 1 ? ' second' : ' seconds') + ' due to inactivity.';
      var main = document.querySelector('.site-main');
      if (main) { main.insertBefore(warning, main.firstChild); }
    } else if (warning) {
      if (idle < warnAt) {
        warning.remove();
      } else {
        var remain = Math.max(1, Math.ceil(idleSeconds - idle));
        warning.textContent = 'Your session will expire in ' + remain +
          (remain === 1 ? ' second' : ' seconds') + ' due to inactivity.';
      }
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

  /* ---- Submit feedback --------------------------------------------------- */
  document.querySelectorAll('form').forEach(function (form) {
    form.addEventListener('submit', function (e) {
      if (e.defaultPrevented) { return; }
      var button = form.querySelector('[type="submit"]');
      if (!button || button.disabled) { return; }
      button.classList.add('is-loading');
      button.disabled = true;
      button.textContent = 'Please wait…';
    });
  });

  /* ---- User dashboard venue selection + date ----------------------------- */
  var venueCards = Array.prototype.slice.call(document.querySelectorAll('.venue-card'));
  if (venueCards.length) {
    var summary = el('udSummary');
    var summaryTitle = el('udSummaryTitle');
    var summaryLocation = el('udSummaryLocation');
    var summaryDate = el('udSummaryDate');
    var summaryPrice = el('udSummaryPrice');
    var summaryNote = el('udSummaryNote');
    var confirmBtn = el('udConfirmBtn');
    var venueKey = el('venueKey');
    var dateInput = el('reservationDate');
    var submittedKey = summary ? summary.getAttribute('data-submitted-key') : '';
    var serverNote = summary ? summary.getAttribute('data-status-note') : '';

    function money(value) {
      var number = Number(value || 0);
      return '₱' + number.toLocaleString('en-PH');
    }
    function refreshVenueSummary() {
      var selected = document.querySelector('.venue-card input[name="venue"]:checked');
      var chosenDate = dateInput ? dateInput.value : '';
      venueCards.forEach(function (card) {
        card.classList.toggle('is-selected', !!selected && card.contains(selected));
      });
      if (venueKey) { venueKey.value = selected ? selected.value : ''; }
      if (summaryDate) {
        summaryDate.textContent = chosenDate ? chosenDate : 'Choose a preferred reservation date.';
      }
      if (summaryNote) {
        summaryNote.textContent =
          selected && selected.value === submittedKey ? serverNote : '';
      }
      if (!selected) {
        if (summaryTitle) { summaryTitle.textContent = 'No venue selected yet'; }
        if (summaryLocation) { summaryLocation.textContent = 'Choose an event card to see details here.'; }
        if (summaryPrice) { summaryPrice.textContent = '₱0'; }
        if (confirmBtn) { confirmBtn.disabled = true; }
        return;
      }
      if (summaryTitle) { summaryTitle.textContent = selected.getAttribute('data-name') || ''; }
      if (summaryLocation) { summaryLocation.textContent = selected.getAttribute('data-location') || ''; }
      if (summaryPrice) { summaryPrice.textContent = money(selected.getAttribute('data-price')); }
      if (confirmBtn) { confirmBtn.disabled = !chosenDate; }
    }
    venueCards.forEach(function (card) {
      var input = card.querySelector('input[name="venue"]');
      if (input) { input.addEventListener('change', refreshVenueSummary); }
    });
    if (dateInput) {
      dateInput.addEventListener('change', refreshVenueSummary);
      dateInput.addEventListener('input', refreshVenueSummary);
    }
    document.querySelectorAll('.venue-image').forEach(function (img) {
      img.addEventListener('error', function () { img.classList.add('image-failed'); });
    });
    refreshVenueSummary();
  }

  /* ---- Logout confirmation ------------------------------------------------ */
  document.querySelectorAll('[data-confirm]').forEach(function (link) {
    link.addEventListener('click', function (event) {
      var message = link.getAttribute('data-confirm') || 'Are you sure?';
      if (!window.confirm(message)) { event.preventDefault(); }
    });
  });
})();
