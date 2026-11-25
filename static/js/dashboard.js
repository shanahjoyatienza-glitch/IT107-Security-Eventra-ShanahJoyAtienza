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
    ips: 'sumIps', otpSent: 'sumOtpSent', otpFailed: 'sumOtpFailed', alerts: 'sumAlerts',
    users: 'sumUsers', active: 'sumActive', verified: 'sumVerified',
    pending: 'sumPending', approved: 'sumApproved', rejected: 'sumRejected',
    unavailable: 'sumUnavailable', completed: 'sumCompleted', reviews: 'sumReviews'
  };

  function updateSummary(data) {
    var s = data.summary;
    var values = {
      success: s.login_success, failed: s.login_failed, locked: s.accounts_locked,
      ips: s.ips_blocked, otpSent: s.otp_sent, otpFailed: s.otp_failed, alerts: s.alerts,
      users: s.total_users, active: s.active_users, verified: s.verified_users,
      pending: s.pending_requests, approved: s.approved_requests, rejected: s.rejected_requests,
      unavailable: s.unavailable_requests, completed: s.completed_requests,
      reviews: s.total_reviews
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

  function fillRequests(rows) {
    var table = document.getElementById('requestTable');
    if (!table || !table.tBodies[0]) { return; }
    var body = table.tBodies[0];
    while (body.firstChild) { body.removeChild(body.firstChild); }

    function textCell(value) {
      var td = document.createElement('td');
      td.textContent = value === null || value === undefined ? '' : String(value);
      return td;
    }

    rows.forEach(function (row) {
      var tr = document.createElement('tr');

      var memberCell = document.createElement('td');
      var memberName = document.createElement('strong');
      memberName.textContent = row.username || '';
      var memberEmail = document.createElement('small');
      memberEmail.textContent = row.email || '';
      memberCell.appendChild(memberName);
      memberCell.appendChild(memberEmail);
      tr.appendChild(memberCell);

      tr.appendChild(textCell(row.venue));
      tr.appendChild(textCell(row.reservation_date));
      tr.appendChild(textCell('₱' + Number(row.price || 0).toLocaleString('en-PH')));

      var statusCell = document.createElement('td');
      var statusBadge = document.createElement('span');
      statusBadge.className = 'admin-status status-' + row.status;
      statusBadge.textContent = String(row.status || '').toUpperCase();
      statusCell.appendChild(statusBadge);
      tr.appendChild(statusCell);

      var availabilityCell = document.createElement('td');
      var availabilityBadge = document.createElement('span');
      availabilityBadge.className = 'admin-availability ' + (row.available ? 'available' : 'unavailable');
      availabilityBadge.textContent = row.available ? 'Available' : 'Unavailable';
      availabilityCell.appendChild(availabilityBadge);
      tr.appendChild(availabilityCell);

      tr.appendChild(textCell(row.created_at));

      var decisionCell = document.createElement('td');
      if (row.status === 'pending') {
        var form = document.createElement('form');
        form.method = 'POST';
        form.action = '/admin/resort/' + row.id + '/review';
        var token = document.createElement('input');
        token.type = 'hidden';
        token.name = 'csrf_token';
        token.value = state.dataset.csrf || '';
        var remark = document.createElement('input');
        remark.type = 'text';
        remark.name = 'remark';
        remark.maxLength = 300;
        remark.className = 'admin-remark';
        remark.placeholder = 'Optional remark';
        var actions = document.createElement('div');
        actions.className = 'admin-decision-actions';
        ['approve', 'reject'].forEach(function (decision) {
          var button = document.createElement('button');
          button.type = 'submit';
          button.name = 'decision';
          button.value = decision;
          button.className = 'admin-mini ' + decision;
          button.textContent = decision === 'approve' ? 'Approve' : 'Reject';
          actions.appendChild(button);
        });
        form.appendChild(token);
        form.appendChild(remark);
        form.appendChild(actions);
        decisionCell.appendChild(form);
      } else {
        decisionCell.textContent = row.decided_at || row.status;
        if (row.note) {
          var note = document.createElement('small');
          note.textContent = row.note;
          decisionCell.appendChild(note);
        }
        if (row.can_complete) {
          var completeForm = document.createElement('form');
          completeForm.method = 'POST';
          completeForm.action = '/admin/resort/' + row.id + '/complete';
          var completeToken = document.createElement('input');
          completeToken.type = 'hidden';
          completeToken.name = 'csrf_token';
          completeToken.value = state.dataset.csrf || '';
          var completeRemark = document.createElement('input');
          completeRemark.type = 'text';
          completeRemark.name = 'remark';
          completeRemark.maxLength = 300;
          completeRemark.className = 'admin-remark';
          completeRemark.placeholder = 'Completion note';
          var completeButton = document.createElement('button');
          completeButton.type = 'submit';
          completeButton.className = 'admin-mini complete';
          completeButton.textContent = 'Mark Completed';
          completeForm.appendChild(completeToken);
          completeForm.appendChild(completeRemark);
          completeForm.appendChild(completeButton);
          decisionCell.appendChild(completeForm);
        }
      }
      tr.appendChild(decisionCell);
      body.appendChild(tr);
    });
  }

  function fillReviews(rows) {
    fillTable('reviewTable', ['username', 'venue_name', 'reservation_id', 'stars', 'review', 'created_at'],
      (rows || []).map(function (r) {
        return {
          username: r.username, venue_name: r.venue_name,
          reservation_id: '#' + r.reservation_id, stars: r.stars + '/5',
          review: r.review, created_at: r.created_at
        };
      }));
  }

  function fillAdminNotifications(rows) {
    fillTable('adminNotificationTable', ['username', 'type', 'title', 'message', 'created_at'],
      (rows || []).map(function (r) {
        return {
          username: r.username,
          type: String(r.type || '').charAt(0).toUpperCase() + String(r.type || '').slice(1),
          title: r.title, message: r.message, created_at: r.created_at
        };
      }));
  }

  function apply(data) {
    updateSummary(data);
    drawChart(data);
    fillTable('ipTable', ['ip', 'count', 'blocked'], data.top_ips.map(function (r) {
      return { ip: r.ip, count: r.count, blocked: r.blocked ? 'Yes' : 'No' };
    }));
    fillTable('flagTable', ['pattern', 'target', 'details', 'flag_date'], data.flags);
    fillTable('userTable', ['id', 'username', 'email', 'role', 'status', 'verified',
      'failed', 'tier', 'last_login'], data.users || []);
    fillTable('eventTable', ['id', 'created_at', 'event_type', 'username_typed',
      'user_id', 'ip_address', 'details', 'user_agent'], data.events);
    fillRequests(data.requests || []);
    fillReviews(data.reviews || []);
    fillAdminNotifications(data.notifications || []);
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
