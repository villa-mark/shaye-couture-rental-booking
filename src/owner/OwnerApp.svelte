<script>
  import { api } from "../lib/api.js";
  import LoginForm from "./components/LoginForm.svelte";
  import StatsBar from "./components/StatsBar.svelte";
  import BookingsTable from "./components/BookingsTable.svelte";
  import FittingList from "./components/FittingList.svelte";
  import RemindersPanel from "./components/RemindersPanel.svelte";
  import CatalogManager from "./components/CatalogManager.svelte";
  import ChangePasswordModal from "./components/ChangePasswordModal.svelte";
  import OwnerCalendar from "./components/OwnerCalendar.svelte";
  import BookingsByDate from "./components/BookingsByDate.svelte";
  import AiAssistant from "./components/AiAssistant.svelte";
  import TransactionsTab from "./components/TransactionsTab.svelte";

  const TABS = [
    { id: "bookings", label: "Bookings" },
    { id: "calendar", label: "Calendar" },
    { id: "delivery", label: "Delivery today" },
    { id: "return", label: "Return today" },
    { id: "catalog", label: "Catalog" },
    { id: "transactions", label: "Transactions" },
    { id: "ai", label: "AI Assistant" },
  ];

  let loggedIn = $state(false);
  let bookings = $state([]);
  let tab = $state("bookings");
  let mobileMenuOpen = $state(false);
  let changePasswordOpen = $state(false);
  const year = new Date().getFullYear();

  function closeMobileMenu() {
    mobileMenuOpen = false;
  }

  function handleKeydown(event) {
    if (event.key === "Escape") closeMobileMenu();
  }

  $effect(() => {
    document.body.style.overflow = mobileMenuOpen ? "hidden" : "";
  });

  async function load() {
    try {
      const d = await api("/api/bookings");
      bookings = d.bookings || [];
      loggedIn = true;
    } catch (e) {
      if (e.message.toLowerCase().includes("log in")) {
        loggedIn = false;
      } else {
        alert(e.message);
      }
    }
  }

  async function handleLogin(password) {
    await api("/api/owner-login", { method: "POST", body: JSON.stringify({ password }) });
    loggedIn = true;
    await load();
  }

  async function logout() {
    try {
      await api("/api/owner-logout", { method: "POST", body: "{}" });
    } catch {
      // ignore
    }
    loggedIn = false;
  }

  async function handleStatusChange(id, status) {
    try {
      await api("/api/bookings", { method: "PATCH", body: JSON.stringify({ id, status }) });
      await load();
    } catch (e) {
      alert(e.message);
      await load();
    }
  }

  async function handleTimesChange(id, pickupTime, returnTime) {
    try {
      await api("/api/bookings", { method: "PATCH", body: JSON.stringify({ id, pickupTime, returnTime }) });
      await load();
    } catch (e) {
      alert(e.message);
      await load();
    }
  }

  async function handleDeleteBooking(id) {
    try {
      await api("/api/bookings", { method: "DELETE", body: JSON.stringify({ id }) });
      await load();
    } catch (e) {
      alert(e.message);
      await load();
    }
  }

  async function handleLogoutClick() {
    closeMobileMenu();
    await logout();
  }

  $effect(() => {
    load();
  });
</script>

<svelte:window onkeydown={handleKeydown} />

{#if !loggedIn}
  <main class="shell">
    <LoginForm onLogin={handleLogin} />
  </main>
{:else}
  <header class="top">
    <div class="top-inner">
      <div class="brand">SHAYE COUTURE<small>OWNER WORKSPACE · CEBU CITY</small></div>
      <div class="head-actions">
        <span class="pill desktop-only">Private dashboard</span>
        <button class="btn secondary desktop-only" onclick={() => (changePasswordOpen = true)}>
          Change password
        </button>
        <a class="btn secondary desktop-only" href="/">Homepage</a>
        <button class="btn secondary desktop-only" onclick={logout}>Log out</button>

        <button
          type="button"
          class="hamburger"
          aria-label="Open menu"
          aria-expanded={mobileMenuOpen}
          aria-controls="owner-mobile-menu"
          onclick={() => (mobileMenuOpen = true)}
        >
          <span class="bar"></span>
          <span class="bar"></span>
          <span class="bar"></span>
        </button>
      </div>
    </div>
  </header>

  <div class="backdrop" class:open={mobileMenuOpen} onclick={closeMobileMenu} aria-hidden="true"></div>

  <nav
    id="owner-mobile-menu"
    class="mobile-menu"
    class:open={mobileMenuOpen}
    aria-label="Owner menu"
    aria-hidden={!mobileMenuOpen}
  >
    <div class="mobile-menu-head">
      <span class="brand-text">Shaye Couture</span>
      <button type="button" class="close-btn" aria-label="Close menu" onclick={closeMobileMenu}>×</button>
    </div>
    <span class="menu-pill">Private dashboard</span>
    <button
      type="button"
      onclick={() => {
        closeMobileMenu();
        changePasswordOpen = true;
      }}
    >
      Change password
    </button>
    <a href="/" onclick={closeMobileMenu}>Homepage</a>
    <button type="button" onclick={handleLogoutClick}>Log out</button>
  </nav>

  {#if changePasswordOpen}
    <ChangePasswordModal onClose={() => (changePasswordOpen = false)} />
  {/if}

  <main class="shell">
    <div class="app">
      <h1>Welcome back.</h1>
      <p class="sub">Manage rental reservations, the dress catalog, and fitting arrangements.</p>

      <nav class="tabs">
        {#each TABS as t (t.id)}
          <button class="tab" class:active={tab === t.id} onclick={() => (tab = t.id)}>
            {t.label}
          </button>
        {/each}
      </nav>

      {#if tab === "bookings"}
        <div class="notice">
          Only mark a rental as <b>Confirmed</b> after checking availability and verifying the reservation
          payment. Confirmed rentals are added to Google Calendar. Fitting requests stay here and are never
          added to the calendar.
        </div>

        <StatsBar {bookings} />

        <div class="layout">
          <div>
            <BookingsTable
              {bookings}
              onRefresh={load}
              onStatusChange={handleStatusChange}
              onTimesChange={handleTimesChange}
              onDelete={handleDeleteBooking}
            />
          </div>
          <aside>
            <FittingList {bookings} />
            <RemindersPanel />
          </aside>
        </div>
      {:else if tab === "calendar"}
        <OwnerCalendar {bookings} />
      {:else if tab === "delivery"}
        <BookingsByDate
          {bookings}
          dateField="pickupDate"
          label="Delivery today"
          emptyText="No dresses are going out today."
        />
      {:else if tab === "return"}
        <BookingsByDate
          {bookings}
          dateField="returnDate"
          label="Return today"
          emptyText="No dresses are due back today."
        />
      {:else if tab === "catalog"}
        <CatalogManager />
      {:else if tab === "transactions"}
        <TransactionsTab />
      {:else}
        <AiAssistant />
      {/if}

      <p class="foot">© {year} Shaye Couture · Private owner dashboard</p>
    </div>
  </main>
{/if}

<style>
  :global(body) {
    --ink: #302a27;
    --muted: #81766e;
    --line: #e9e1da;
    --paper: #faf8f5;
    background: #faf8f5;
    font: 14px/1.5 Arial, sans-serif;
  }
  .shell {
    max-width: 1280px;
    margin: auto;
    padding: 24px 22px 30px;
  }
  .top {
    position: sticky;
    top: 0;
    z-index: 100;
    background: var(--paper);
    border-bottom: 1px solid var(--line);
  }
  .top-inner {
    max-width: 1280px;
    margin: auto;
    padding: 16px 22px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px 16px;
  }
  .head-actions {
    display: flex;
    gap: 9px;
    align-items: center;
    flex-wrap: wrap;
  }
  .head-actions .btn {
    text-decoration: none;
  }
  .hamburger {
    display: none;
    flex-direction: column;
    justify-content: center;
    gap: 5px;
    width: 38px;
    height: 38px;
    border: 1px solid var(--line);
    background: transparent;
    cursor: pointer;
    padding: 0;
    flex-shrink: 0;
  }
  .hamburger .bar {
    display: block;
    width: 18px;
    height: 2px;
    margin: 0 auto;
    background: var(--ink);
  }
  .backdrop {
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 399;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.25s ease;
  }
  .backdrop.open {
    opacity: 1;
    pointer-events: auto;
  }
  .mobile-menu {
    position: fixed;
    top: 0;
    right: 0;
    height: 100%;
    width: min(300px, 82vw);
    background: var(--paper);
    box-shadow: -8px 0 24px rgba(0, 0, 0, 0.15);
    z-index: 400;
    display: flex;
    flex-direction: column;
    padding: 6px 22px 18px;
    transform: translateX(100%);
    transition: transform 0.28s ease;
    overflow-y: auto;
    color: var(--ink);
  }
  .mobile-menu.open {
    transform: translateX(0);
  }
  .mobile-menu-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 16px 0 10px;
    border-bottom: 1px solid var(--line);
    margin-bottom: 4px;
  }
  .mobile-menu-head .brand-text {
    font: 22px Georgia, serif;
    letter-spacing: 0.06em;
  }
  .close-btn {
    border: 0;
    background: none;
    font-size: 28px;
    line-height: 1;
    cursor: pointer;
    color: var(--ink);
    padding: 0;
  }
  .mobile-menu a,
  .mobile-menu button:not(.close-btn) {
    padding: 14px 0;
    border: 0;
    border-bottom: 1px solid var(--line);
    background: none;
    text-align: left;
    font-size: 13px;
    color: var(--ink);
    cursor: pointer;
    font-family: inherit;
    text-decoration: none;
  }
  .menu-pill {
    display: block;
    padding: 14px 0 0;
    font-size: 11px;
    color: var(--muted);
  }
  .brand {
    font: 24px Georgia, serif;
    letter-spacing: 0.08em;
  }
  .brand small {
    display: block;
    font: 10px Arial, sans-serif;
    color: var(--muted);
    letter-spacing: 0.16em;
    margin-top: 5px;
  }
  .pill {
    border: 1px solid var(--line);
    border-radius: 30px;
    padding: 7px 11px;
    color: var(--muted);
    font-size: 11px;
  }
  .btn {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 10px 15px;
    border-radius: 8px;
    cursor: pointer;
  }
  .btn.secondary {
    background: #eee8e2;
    color: var(--ink);
  }
  h1 {
    font: 34px Georgia, serif;
    font-weight: 400;
    margin: 0 0 5px;
  }
  .sub {
    color: var(--muted);
    margin: 0 0 25px;
  }
  .tabs {
    display: flex;
    gap: 6px;
    border-bottom: 1px solid var(--line);
    margin-bottom: 20px;
    overflow-x: auto;
    -webkit-overflow-scrolling: touch;
    overscroll-behavior-x: contain;
    touch-action: pan-x;
    scrollbar-width: thin;
  }
  .tab {
    border: 0;
    background: none;
    padding: 10px 16px;
    font: 13px Arial, sans-serif;
    color: var(--muted);
    cursor: pointer;
    border-bottom: 2px solid transparent;
    margin-bottom: -1px;
    white-space: nowrap;
    flex-shrink: 0;
  }
  .tab.active {
    color: var(--ink);
    border-bottom-color: var(--ink);
    font-weight: bold;
  }
  .notice {
    background: #fff8ed;
    border: 1px solid #efdfc5;
    color: #795d35;
    padding: 12px 15px;
    border-radius: 10px;
    margin: 16px 0 22px;
  }
  .layout {
    display: grid;
    grid-template-columns: 1fr 320px;
    gap: 18px;
  }
  .foot {
    text-align: center;
    color: var(--muted);
    font-size: 11px;
    margin: 22px 0;
  }

  @media (max-width: 850px) {
    .layout {
      grid-template-columns: 1fr;
    }
  }
  @media (max-width: 560px) {
    .shell {
      padding: 18px 13px 24px;
    }
    .top-inner {
      padding: 12px 13px;
      align-items: flex-start;
    }
    .brand {
      font-size: 20px;
    }
    .head-actions {
      gap: 7px;
    }
    .head-actions .btn,
    .pill {
      padding: 8px 11px;
      font-size: 11px;
    }
    h1 {
      font-size: 29px;
    }
    .desktop-only {
      display: none;
    }
    .hamburger {
      display: flex;
    }
    .tab {
      padding: 9px 12px;
      font-size: 12px;
    }
  }
</style>
