/* =========================================
   EVENTRA — DASHBOARD JS (Admin vs User)
   v2.8 — Event Details Modal Added
========================================= */

(function () {
  "use strict";

  // ---------- HELPERS ----------
  const $  = (sel, ctx = document) => ctx.querySelector(sel);
  const $$ = (sel, ctx = document) => Array.from(ctx.querySelectorAll(sel));
  const uid = () => Math.random().toString(36).slice(2, 9);

  const fmtMoney = (n) =>
    "₱" + Number(n || 0).toLocaleString("en-US", { maximumFractionDigits: 0 });

  const fmtDate = (iso) => {
    if (!iso) return "TBA";
    try {
      return new Date(iso + "T00:00:00").toLocaleDateString("en-US", {
        month: "short", day: "numeric", year: "numeric",
      });
    } catch { return iso; }
  };

  function escapeHtml(s) {
    return String(s == null ? "" : s).replace(/[&<>"']/g, (c) => ({
      "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;",
    })[c]);
  }

  // ---------- ROLE / STATE ----------
  const ROLE = document.body.dataset.role || "user";
  const IS_ADMIN = ROLE === "admin";

  const STORE_KEY = "eventra_dashboard_v9";
  
  const defaultState = () => ({
    events: [
      {
        id: "evt-1",
        title: "Discovery Samal — Event Venues & Glamping Soirée",
        category: "Resort Event Venue",
        date: "Open Year-Round (By Reservation) | Glamping Soirée: Every Saturday, 5:30 PM – 9:30 PM",
        location: "Barangay Limao, Island Garden City of Samal, Davao del Norte (Boat transfers via Davao Welcome Center)",
        price: 2700,
        capacity: 200,
        registered: 120,
        ticketOptions: ["Glamping Soirée Dinner Pass (₱2,700)", "Private Event / MICE Package (Custom Quote), Destination Wedding Package (Custom Quote)"],
        desc: "Located on the shores of Samal Island, this luxury resort features the Samal Grand Ballroom—one of the largest convention centers in the Davao region—alongside beachfront wedding lawns and the Haribar Lounge beachfront dining area.",
        owner: "Discovery Hospitality Corporation (Discovery Samal)",
        image: "https://image-tc.galaxy.tf/wijpeg-eznmcanzmo9ljqaokct7f6p7y/66_standard.jpg?crop=0%2C7%2C2000%2C1500&width=1140"
      },
      {
        id: "evt-2",
        title: "Acacia Hotel Davao — Grand Acacia Ballroom",
        category: "Hotel Ballroom",
        date: "Open Year-Round (By Reservation)",
        location: "J.P. Laurel Avenue, Lanang, Davao City, Davao del Sur",
        price: 1500,
        capacity: 300,
        registered: 145,
        ticketOptions: ["Banquet / Wedding Package (Starts ~₱1,500/head)", 
                        "Corporate Seminar / Full-Day MICE Package",
                        "Collapsible Function Room Booking (Durio, Vanda, Garcinia)"
                      ],
        desc: "Located in Lanang, Davao City, the Grand Acacia Ballroom features statement leaf-and-branch chandeliers, accommodating up to 300 guests in a round-table setup alongside collapsible function rooms for intimate gatherings.",
        owner: "Acacia Hotels & Resorts (Acacia Hotel Davao)",
        image: "https://cf.bstatic.com/xdata/images/hotel/max1024x768/715705692.jpg?k=7a5f860dde3b781d67f6829e20f8161a221b51473ea19c069c908bcd30a66564&o="
      },
      {
        id: "evt-3",
        title: "Founder & Investor Meetup",
        category: "Networking",
        date: "2025-12-02",
        location: "Rooftop Lounge 88, Miami",
        price: 35,
        capacity: 100,
        registered: 58,
        ticketOptions: ["Founder Ticket", "Investor Pass"],
        desc: "An exclusive networking evening connecting early-stage founders with venture capital partners and angels.",
        owner: "System",
        image: "https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80"
      },
      {
        id: "evt-4",
        title: "Indie Soundwaves Concert",
        category: "Music",
        date: "2025-12-18",
        location: "Starlight Arena, LA",
        price: 29,
        capacity: 500,
        registered: 350,
        ticketOptions: ["Floor Standing", "Front Row VIP"],
        desc: "A night showcasing top breakout indie bands with immersive light displays and acoustic sets.",
        owner: "System",
        image: "https://images.unsplash.com/photo-1470225620780-dba8ba36b745?auto=format&fit=crop&w=800&q=80"
      }
    ],
    attendees: [],
    activity: [],
    settings: { email: "", org: "" },
  });

  function loadState() {
    try {
      const raw = localStorage.getItem(STORE_KEY);
      if (!raw || raw === "{}") return defaultState();
      const parsed = JSON.parse(raw);
      if (!parsed.events || parsed.events.length === 0) return defaultState();
      return parsed;
    } catch { return defaultState(); }
  }

  let state = loadState();
  function saveState() {
    try { localStorage.setItem(STORE_KEY, JSON.stringify(state)); } catch {}
  }

  // ---------- IDENTITY ----------
  const sidebarName = $("#sidebarName");
  const sidebarAvatar = $("#sidebarAvatar");
  const ME = window.EVENTRA_CONTEXT?.userName || sidebarName?.textContent.trim() || "Guest";

  if (sidebarName && sidebarAvatar) {
    sidebarAvatar.textContent = (ME.charAt(0) || "U").toUpperCase();
  }

  // ---------- TOAST ----------
  function toast(message, type = "info") {
    const container = $("#toastContainer");
    if (!container) return;
    const icons = {
      success: "fa-circle-check",
      error: "fa-circle-exclamation",
      info: "fa-circle-info",
    };

    const el = document.createElement("div");
    const colorClass =
      type === "success" ? "border-emerald-500/50 text-emerald-400" :
      type === "error"   ? "border-red-500/50 text-red-400" :
                           "border-blue-500/50 text-blue-400";

    el.className =
      `pointer-events-auto flex items-center gap-3 px-4 py-3 rounded-2xl border shadow-2xl ` +
      `text-xs font-semibold backdrop-blur-xl transform transition duration-300 ` +
      `translate-y-2 opacity-0 bg-slate-900 ${colorClass}`;
    el.innerHTML = `<i class="fas ${icons[type] || icons.info} text-base"></i><span class="text-slate-200">${escapeHtml(message)}</span>`;

    container.appendChild(el);
    setTimeout(() => el.classList.remove("translate-y-2", "opacity-0"), 10);
    setTimeout(() => {
      el.classList.add("translate-y-2", "opacity-0");
      setTimeout(() => el.remove(), 300);
    }, 3500);
  }

  // ---------- NAVIGATION (For User) ----------
  $$(".nav-item").forEach((item) => {
    item.addEventListener("click", (e) => {
      e.preventDefault();

      $$(".view").forEach((v) => v.classList.add("hidden"));
      const target = $("#view-" + item.dataset.view);
      if (target) target.classList.remove("hidden");

      $$(".nav-item").forEach((n) => {
        n.classList.remove("active", "text-blue-400", "bg-blue-500/10", "border-blue-500/20");
        n.classList.add("text-slate-400", "border-transparent");
      });
      item.classList.add("active", "text-blue-400", "bg-blue-500/10", "border-blue-500/20");
      item.classList.remove("text-slate-400", "border-transparent");

      const label = item.querySelector("span")?.textContent || "";
      const pageTitle = $("#pageTitle");
      const pageSub   = $("#pageSub");

      if (pageTitle) pageTitle.textContent = label;
      if (pageSub) {
        pageSub.textContent =
          item.dataset.view === "browse"
            ? "Find and reserve your next experience."
            : "View active tickets and book new events.";
      }

      $("#sidebar")?.classList.add("-translate-x-full");
    });
  });

  // ---------- ADMIN LOGIC ----------
  function renderAdminEvents() {
    const grid = $("#eventsGrid");
    if (!IS_ADMIN || !grid) return;

    const statEv = $("#adminStatEvents");
    const statCap = $("#adminStatCapacity");
    const statReg = $("#adminStatRegistered");
    
    if (statEv) statEv.textContent = state.events.length;
    if (statCap) statCap.textContent = state.events.reduce((sum, e) => sum + e.capacity, 0);
    if (statReg) statReg.textContent = state.events.reduce((sum, e) => sum + e.registered, 0);

    if (!state.events.length) {
      grid.innerHTML = `
        <div class="col-span-full py-16 text-center text-slate-500">
          <i class="fas fa-calendar-plus text-4xl mb-3"></i>
          <p class="text-sm">No events yet. Create one to get started!</p>
        </div>`;
      return;
    }

    grid.innerHTML = state.events.map((e) => {
      const fill = Math.min(100, (e.registered / e.capacity) * 100);
      
      return `
      <article class="glass-panel rounded-3xl overflow-hidden p-6 space-y-4 border border-slate-800 hover:border-purple-500/30 transition-colors">
        <div class="flex items-start justify-between">
          <h4 class="text-lg font-bold text-white truncate pr-2">${escapeHtml(e.title)}</h4>
          <span class="px-2.5 py-1 rounded-md text-[10px] font-bold uppercase tracking-wider bg-purple-500/20 text-purple-400 border border-purple-500/30">
            ${escapeHtml(e.category || "General")}
          </span>
        </div>
        
        <div class="text-xs text-slate-400 space-y-2">
          <div class="flex items-center gap-2"><i class="far fa-calendar text-slate-500 w-4"></i>${fmtDate(e.date)}</div>
          <div class="flex items-center gap-2"><i class="fas fa-location-dot text-slate-500 w-4"></i>${escapeHtml(e.location || "TBA")}</div>
          <div class="flex items-center gap-2"><i class="fas fa-tag text-slate-500 w-4"></i>${e.price > 0 ? fmtMoney(e.price) : "Free"}</div>
        </div>

        <div class="pt-2">
          <div class="flex justify-between text-[11px] font-medium mb-1.5">
            <span class="text-slate-400">Capacity</span>
            <span class="text-slate-200">${e.registered} / ${e.capacity}</span>
          </div>
          <div class="h-1.5 bg-slate-800 rounded-full overflow-hidden">
            <div class="h-full bg-gradient-to-r from-purple-500 to-pink-500 rounded-full" style="width:${fill}%"></div>
          </div>
        </div>
      </article>`;
    }).join("");
  }

  async function renderAdminUsers() {
    const body = $("#usersBody");
    if (!IS_ADMIN || !body) return;

    try {
      const res = await fetch("/admin/api/users");
      const users = await res.json();
      
      const tag = $("#usersCountTag");
      if (tag) tag.textContent = `${users.length} total`;

      body.innerHTML = users.map((u) => `
        <tr class="border-b border-slate-800/60 hover:bg-slate-800/30">
          <td class="px-6 py-4 font-semibold text-white">${escapeHtml(u.name)}</td>
          <td class="px-6 py-4 text-slate-400">${escapeHtml(u.email)}</td>
          <td class="px-6 py-4">
            <span class="px-2.5 py-1 rounded-md text-[11px] font-bold ${u.role === 'admin' ? 'bg-purple-500/20 text-purple-400 border border-purple-500/20' : 'bg-blue-500/20 text-blue-400 border border-blue-500/20'}">
              ${escapeHtml(u.role)}
            </span>
          </td>
          <td class="px-6 py-4 text-slate-400">${escapeHtml(u.joined)}</td>
        </tr>
      `).join("");
    } catch {
      body.innerHTML = `<tr><td colspan="4" class="py-4 text-red-400 text-center">Failed to load users.</td></tr>`;
    }
  }

  // Admin Create Event Form Submit
  $("#eventForm")?.addEventListener("submit", (e) => {
    e.preventDefault();
    const title = $("#evTitle")?.value.trim();
    const date = $("#evDate")?.value;
    const capacity = parseInt($("#evCapacity")?.value, 10);
    const price = parseFloat($("#evPrice")?.value) || 0;
    const category = $("#evCategory")?.value || "General";
    const location = $("#evLocation")?.value.trim() || "TBA";
    const optionsStr = $("#evOptions")?.value || "General";
    const desc = $("#evDesc")?.value.trim() || "";

    if (!title || !date || !capacity) return toast("Fill in title, date, and capacity.", "error");

    const optionsArray = optionsStr.split(",").map(s => s.trim()).filter(Boolean);

    state.events.push({
      id: uid(), title, date, capacity, location, price, category, desc,
      ticketOptions: optionsArray.length ? optionsArray : ["General"],
      registered: 0, owner: ME,
      image: "https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=800&q=80"
    });

    saveState();
    renderAdminEvents();
    $("#eventModal")?.classList.add("hidden");
    e.target.reset();
    toast("Event created successfully!", "success");
  });


  // =========================================
  // USER LOGIC (Filter, Sort, Render)
  // =========================================
  let activeCategory = "all";
  let currentSort = "date";
  let searchQuery = "";

  function initFilters() {
    const filterButtons = $$("#categoryFilters button");
    filterButtons.forEach(btn => {
      btn.addEventListener("click", () => {
        filterButtons.forEach(b => {
          b.className = "px-4 py-2 rounded-xl text-xs font-semibold whitespace-nowrap transition bg-slate-800/80 text-slate-300 hover:bg-slate-700 hover:text-white";
        });
        btn.className = "px-4 py-2 rounded-xl text-xs font-semibold whitespace-nowrap transition bg-blue-600 text-white shadow-md shadow-blue-600/30";
        
        activeCategory = btn.getAttribute("data-cat");
        renderUserEvents();
      });
    });

    const sortSelect = $("#sortBySelect");
    if (sortSelect) {
      sortSelect.addEventListener("change", (e) => {
        currentSort = e.target.value;
        renderUserEvents();
      });
    }

    const searchInput = $("#globalSearchInput");
    if (searchInput) {
      searchInput.addEventListener("input", (e) => {
        searchQuery = e.target.value.toLowerCase();
        renderUserEvents();
      });
    }
  }

  // --- NEW: Handle View Details Modal ---
  let currentViewingEventId = null;

  window.openEventDetails = function(id) {
    const ev = state.events.find(e => e.id === id);
    if (!ev) return;
    
    currentViewingEventId = id;

    // Fill modal with data
    $("#modalEventImg").src = ev.image || "https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=800&q=80";
    $("#modalEventCategory").textContent = ev.category || "General";
    $("#modalEventTitle").textContent = ev.title;
    $("#modalEventDate").textContent = fmtDate(ev.date);
    $("#modalEventLocation").textContent = ev.location || "TBA";
    $("#modalEventPrice").textContent = ev.price > 0 ? fmtMoney(ev.price) : "Free";
    $("#modalEventDesc").textContent = ev.desc || "No description available.";

    // Show modal
    $("#eventDetailModal").classList.remove("hidden");
  };

  // Close modal listeners
  $("#closeDetailModal")?.addEventListener("click", () => {
    $("#eventDetailModal").classList.add("hidden");
  });
  $("#closeDetailModalBtn")?.addEventListener("click", () => {
    $("#eventDetailModal").classList.add("hidden");
  });
  $("#eventDetailModal")?.addEventListener("click", (e) => {
    if (e.target.id === "eventDetailModal") {
      $("#eventDetailModal").classList.add("hidden");
    }
  });

  // Modal Book Now button
  $("#modalQuickBookBtn")?.addEventListener("click", () => {
    if (currentViewingEventId) {
      $("#eventDetailModal").classList.add("hidden");
      scrollToForm(currentViewingEventId);
    }
  });


  function renderUserEvents() {
    const grid   = $("#userEventsGrid");
    const select = $("#bookEventId");
    if (IS_ADMIN || !grid) return;

    if (!state.events.length) {
      grid.innerHTML = `
        <div class="col-span-full py-16 text-center text-slate-500">
          <i class="fas fa-calendar-xmark text-4xl mb-3"></i>
          <p class="text-sm">No events available right now. Check back later!</p>
        </div>`;
      if (select) select.innerHTML = `<option value="" disabled selected>No events available</option>`;
      return;
    }

    let filteredEvents = state.events.filter(e => {
      const matchesCategory = activeCategory === "all" || e.category === activeCategory;
      const matchesSearch = e.title.toLowerCase().includes(searchQuery) || 
                            e.location.toLowerCase().includes(searchQuery);
      return matchesCategory && matchesSearch;
    });

    if (currentSort === "date") {
      filteredEvents.sort((a, b) => new Date(a.date) - new Date(b.date));
    } else if (currentSort === "popularity") {
      filteredEvents.sort((a, b) => b.registered - a.registered);
    } else if (currentSort === "price-low") {
      filteredEvents.sort((a, b) => a.price - b.price);
    }

    if (filteredEvents.length === 0) {
      grid.innerHTML = `
        <div class="col-span-full py-16 text-center text-slate-500">
          <i class="fas fa-search-minus text-4xl mb-3"></i>
          <p class="text-sm">No events match your filters.</p>
        </div>`;
    } else {
      grid.innerHTML = filteredEvents.map((e) => {
        const fill = Math.min(100, (e.registered / e.capacity) * 100);
        const left = Math.max(0, e.capacity - e.registered);
        
        const imgUrl = e.image || "https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=800&q=80";

        return `
          <article class="glass-card rounded-3xl overflow-hidden flex flex-col justify-between group">
            <div>
              <div class="relative h-48 overflow-hidden cursor-pointer" onclick="openEventDetails('${e.id}')">
                <img src="${imgUrl}" alt="${escapeHtml(e.title)}" class="w-full h-full object-cover group-hover:scale-105 transition duration-500">
                <div class="absolute inset-0 bg-gradient-to-t from-slate-950 via-slate-950/20 to-transparent"></div>
                <span class="absolute top-3 left-3 bg-slate-900/80 backdrop-blur-md border border-slate-700/60 text-blue-400 text-[11px] font-bold px-3 py-1 rounded-full uppercase tracking-wider">
                  ${escapeHtml(e.category || "General")}
                </span>
                <div class="absolute bottom-3 left-4 right-4 flex items-center justify-between text-xs text-slate-300">
                  <span><i class="far fa-calendar-alt text-blue-400 mr-1.5"></i>${fmtDate(e.date)}</span>
                  <span class="font-bold text-emerald-400 bg-emerald-500/10 px-2.5 py-0.5 rounded-lg border border-emerald-500/20">
                    ${e.price > 0 ? "From " + fmtMoney(e.price) : "Free"}
                  </span>
                </div>
              </div>

              <div class="p-6 space-y-4">
                <div>
                  <h3 class="text-lg font-bold text-white group-hover:text-blue-400 transition truncate cursor-pointer" onclick="openEventDetails('${e.id}')">
                    ${escapeHtml(e.title)}
                  </h3>
                  <p class="text-xs text-slate-400 mt-1 line-clamp-2">
                    ${escapeHtml(e.desc || "Join us for this event!")}
                  </p>
                </div>

                <div class="text-xs text-slate-400 space-y-1">
                  <div class="flex items-center gap-2">
                    <i class="fas fa-map-marker-alt text-slate-500 w-4"></i>
                    <span class="truncate">${escapeHtml(e.location || "TBA")}</span>
                  </div>
                </div>

                <div class="space-y-1.5">
                  <div class="flex justify-between text-[11px] font-medium">
                    <span class="text-slate-400">Seats Reserved</span>
                    <span class="${left < 10 ? "text-red-400 font-bold" : "text-slate-300"}">
                      ${left} left
                    </span>
                  </div>
                  <div class="w-full h-1.5 bg-slate-800 rounded-full overflow-hidden">
                    <div class="h-full bg-gradient-to-r from-blue-500 to-purple-500 rounded-full" style="width:${fill}%"></div>
                  </div>
                </div>
              </div>
            </div>

            <div class="px-6 pb-6 pt-2 flex items-center gap-3">
              <!-- NEW: View Details button -->
              <button onclick="openEventDetails('${e.id}')"
                      class="flex-1 py-2.5 px-3 bg-slate-800 hover:bg-slate-700 text-slate-200 
                             text-xs font-semibold rounded-xl transition text-center border border-slate-700">
                Details
              </button>
              <button onclick="scrollToForm('${e.id}')"
                      class="flex-1 py-2.5 px-3 bg-blue-600 hover:bg-blue-500 text-white 
                             text-xs font-semibold rounded-xl shadow-lg shadow-blue-600/20 transition text-center">
                Book Now
              </button>
            </div>
          </article>`;
      }).join("");
    }

    if (select) {
      select.innerHTML =
        `<option value="" disabled selected>-- Choose an event --</option>` +
        filteredEvents.map((e) =>
          `<option value="${e.id}">${escapeHtml(e.title)} (${fmtDate(e.date)})</option>`
        ).join("");
    }
  }

  $("#bookEventId")?.addEventListener("change", (e) => {
    const ev = state.events.find((x) => x.id === e.target.value);
    const typeSelect = $("#bookTicketType");
    if (!ev || !typeSelect) return;

    typeSelect.disabled = false;
    typeSelect.innerHTML = "";

    const opts = (ev.ticketOptions && ev.ticketOptions.length) ? ev.ticketOptions : ["General"];
    opts.forEach((opt) => {
      const option = document.createElement("option");
      option.value = opt;
      option.dataset.price = ev.price || 0;
      option.textContent = `${opt} ${ev.price > 0 ? "(" + fmtMoney(ev.price) + ")" : "(Free)"}`;
      typeSelect.appendChild(option);
    });

    updateBookingTotal();
  });

  const qtyInput   = $("#bookQty");
  const totalLabel = $("#bookingTotalCost");

  function updateBookingTotal() {
    if (!qtyInput || !totalLabel) return;
    const ev = state.events.find((x) => x.id === $("#bookEventId")?.value);
    const qty = parseInt(qtyInput.value, 10) || 1;
    const price = ev ? ev.price : 0;
    totalLabel.textContent = `₱${(price * qty).toFixed(2)}`;
  }

  $("#qtyMinus")?.addEventListener("click", () => {
    if (!qtyInput) return;
    if (parseInt(qtyInput.value, 10) > 1) {
      qtyInput.value = parseInt(qtyInput.value, 10) - 1;
      updateBookingTotal();
    }
  });
  $("#qtyPlus")?.addEventListener("click", () => {
    if (!qtyInput) return;
    if (parseInt(qtyInput.value, 10) < 10) {
      qtyInput.value = parseInt(qtyInput.value, 10) + 1;
      updateBookingTotal();
    }
  });
  qtyInput?.addEventListener("input", updateBookingTotal);

  window.scrollToForm = function (id) {
    $$(".nav-item").forEach((n) => {
      n.classList.remove("active", "text-blue-400", "bg-blue-500/10", "border-blue-500/20");
      n.classList.add("text-slate-400", "border-transparent");
    });
    const nav = $('[data-view="mybookings"]');
    nav?.classList.add("active", "text-blue-400", "bg-blue-500/10", "border-blue-500/20");
    nav?.classList.remove("text-slate-400", "border-transparent");

    $$(".view").forEach((v) => v.classList.add("hidden"));
    $("#view-mybookings")?.classList.remove("hidden");

    const pageTitle = $("#pageTitle");
    const pageSub   = $("#pageSub");
    if (pageTitle) pageTitle.textContent = "My Bookings";
    if (pageSub)   pageSub.textContent   = "View active tickets and book new events.";

    const select = $("#bookEventId");
    if (select) {
      select.value = id;
      select.dispatchEvent(new Event("change"));
    }

    $("#view-mybookings")?.scrollIntoView({ behavior: "smooth" });
    $("#sidebar")?.classList.add("-translate-x-full");
  };

  function renderUserBookings() {
    const body = $("#userBookingsBody");
    if (IS_ADMIN || !body) return;

    const myBookings = state.attendees.filter((a) => a.name === ME);

    const badge = $("#bookingBadgeCount");
    if (badge) badge.textContent = myBookings.length;

    if (!myBookings.length) {
      body.innerHTML = `
        <tr>
          <td colspan="6" class="text-center py-12 text-slate-500 text-xs">
            <i class="fas fa-ticket-alt text-3xl mb-2 block text-slate-600"></i>
            You have no active event bookings.
          </td>
        </tr>`;
      return;
    }

    body.innerHTML = myBookings.map((b) => {
      const ev = state.events.find((e) => e.title === b.event);
      return `
        <tr class="hover:bg-slate-900/40 transition">
          <td class="px-6 py-4 font-semibold text-white truncate max-w-[180px]">
            ${escapeHtml(b.event)}
          </td>
          <td class="px-6 py-4 text-xs text-slate-300 whitespace-nowrap">
            ${ev ? fmtDate(ev.date) : "N/A"}
          </td>
          <td class="px-6 py-4 text-xs text-slate-400 truncate max-w-[150px]">
            ${b.venue ? `<strong>${escapeHtml(b.venue)}</strong>` : (ev ? escapeHtml(ev.location || "TBA") : "TBA")}
          </td>
          <td class="px-6 py-4 text-xs font-medium text-purple-400">
            ${escapeHtml(b.ticket)}
          </td>
          <td class="px-6 py-4">
            <span class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full 
                         text-[11px] font-bold bg-emerald-500/10 text-emerald-400 
                         border border-emerald-500/20">
              <span class="w-1.5 h-1.5 rounded-full bg-emerald-400"></span> Confirmed
            </span>
          </td>
          <td class="px-6 py-4 text-right">
            <button onclick="cancelBooking('${b.id}')"
                    class="p-2 text-slate-400 hover:text-red-400 hover:bg-red-500/10 rounded-lg transition"
                    title="Cancel Booking">
              <i class="fas fa-trash-alt"></i>
            </button>
          </td>
        </tr>`;
    }).join("");
  }

  window.cancelBooking = function (bookingId) {
    state.attendees = state.attendees.filter((a) => a.id !== bookingId);
    saveState();
    renderUserBookings();
    updateDashboardStats();
    toast("Booking cancelled.", "info");
  };

  $("#bookingForm")?.addEventListener("submit", (e) => {
    e.preventDefault();
    const eventId = $("#bookEventId")?.value;
    if (!eventId) return toast("Please select an event.", "error");

    const ev = state.events.find((x) => x.id === eventId);
    if (!ev) return;

    const qty = parseInt($("#bookQty")?.value, 10) || 1;
    if (ev.registered + qty > ev.capacity) {
      return toast("Not enough seats available for this event.", "error");
    }

    ev.registered += qty;
    const chosenVenue = $("#bookVenue")?.value || "Main Hall";

    state.attendees.push({
      id: uid(),
      name: ($("#bookName")?.value || ME).trim(),
      email: ($("#bookEmail")?.value || "").trim(),
      event: ev.title,
      ticket: $("#bookTicketType")?.value || "General",
      venue: chosenVenue,
      qty,
      status: "confirmed",
    });

    saveState();
    toast(`Booked ${qty} ticket(s) for ${ev.title} at ${chosenVenue}!`, "success");

    $("#bookingForm").reset();
    if ($("#bookName")) $("#bookName").value = ME;
    if ($("#bookTicketType")) {
      $("#bookTicketType").innerHTML = `<option value="">Select an event first</option>`;
      $("#bookTicketType").disabled = true;
    }
    if (totalLabel) totalLabel.textContent = "₱0.00";

    renderUserEvents();
    renderUserBookings();
    updateDashboardStats();
  });

  function updateDashboardStats() {
    if (IS_ADMIN) return;
    const myBookings = state.attendees.filter((a) => a.name === ME);
    const statReg = $("#statRegistered");
    const statTkt = $("#statTickets");
    if (statReg) statReg.textContent = myBookings.length;
    if (statTkt) statTkt.textContent = myBookings.reduce((s, b) => s + (b.qty || 1), 0);
  }

  // =========================================
  // START
  // =========================================
  function init() {
    if (IS_ADMIN) {
      renderAdminEvents();
      renderAdminUsers();
    } else {
      initFilters();
      renderUserEvents();
      renderUserBookings();
      updateDashboardStats();
    }
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();