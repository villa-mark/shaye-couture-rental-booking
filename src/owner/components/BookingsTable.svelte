<script>
  import { downloadBookingsCsv } from "../../lib/csv.js";
  import BookingTimeEditor from "./BookingTimeEditor.svelte";

  let { bookings, onRefresh, onStatusChange, onTimesChange, onDelete } = $props();

  let search = $state("");
  let filter = $state("all");
  let pendingIds = $state(new Set());
  let deletingIds = $state(new Set());
  let savingTimeIds = $state(new Set());
  let isMobile = $state(false);

  function formatTimeLabel(value) {
    const [h, m] = value.split(":").map(Number);
    const period = h < 12 ? "AM" : "PM";
    const displayHour = h % 12 === 0 ? 12 : h % 12;
    return `${displayHour}:${String(m).padStart(2, "0")} ${period}`;
  }

  const TIME_SLOTS = Array.from({ length: 48 }, (_, i) => {
    const h = Math.floor(i / 2);
    const m = i % 2 === 0 ? "00" : "30";
    const value = `${String(h).padStart(2, "0")}:${m}`;
    return { value, label: formatTimeLabel(value) };
  });

  // Many bookings (ones migrated from the pre-existing spreadsheets, plus a
  // few early live bookings from before pickup/return time fields existed)
  // have no recorded pickupTime/returnTime at all. Without a return time,
  // the same-day-turnover conflict check can't verify a safe gap and blocks
  // the whole return day — filling it in here lets same-day rebooking open
  // up for those bookings without needing a new booking submission.
  async function saveTimes(x, pickupTime, returnTime) {
    savingTimeIds = new Set(savingTimeIds).add(x.id);
    try {
      await onTimesChange(x.id, pickupTime, returnTime);
    } finally {
      const next = new Set(savingTimeIds);
      next.delete(x.id);
      savingTimeIds = next;
    }
  }

  $effect(() => {
    const mq = window.matchMedia("(max-width: 768px)");
    isMobile = mq.matches;
    const handler = (e) => (isMobile = e.matches);
    mq.addEventListener("change", handler);
    return () => mq.removeEventListener("change", handler);
  });

  const RENTAL_OPTIONS = ["Pending owner review", "Contacted", "Confirmed", "Completed", "Declined"];
  const FITTING_OPTIONS = ["Fitting request", "Contacted", "Fitting confirmed", "Declined"];

  let shown = $derived.by(() => {
    const q = search.toLowerCase();
    return bookings.filter((x) => {
      // This tab is for active requests only — declined and completed ones
      // are done, so they're never shown here regardless of the filter.
      if (x.status === "Declined" || x.status === "Completed") return false;
      if (filter === "rentals" && x.type === "Fitting") return false;
      if (filter === "fittings" && x.type !== "Fitting") return false;
      if (filter === "pending" && (x.type === "Fitting" || x.status === "Confirmed")) return false;
      if (filter === "confirmed" && x.status !== "Confirmed") return false;
      return [x.name, x.phone, x.dress, x.address].join(" ").toLowerCase().includes(q);
    });
  });

  async function changeStatus(id, status) {
    pendingIds = new Set(pendingIds).add(id);
    try {
      await onStatusChange(id, status);
    } finally {
      const next = new Set(pendingIds);
      next.delete(id);
      pendingIds = next;
    }
  }

  async function handleDelete(x) {
    const label = x.type === "Fitting" ? "fitting request" : "rental booking";
    if (!confirm(`Delete this ${label} for ${x.name}? This cannot be undone.`)) return;
    deletingIds = new Set(deletingIds).add(x.id);
    try {
      await onDelete(x.id);
    } finally {
      const next = new Set(deletingIds);
      next.delete(x.id);
      deletingIds = next;
    }
  }
</script>

<section class="panel">
  <div class="panel-head">
    <h2>Booking requests</h2>
    <div class="tools">
      <input class="field" placeholder="Search customer or dress" bind:value={search} />
      <select class="field" bind:value={filter}>
        <option value="all">All requests</option>
        <option value="rentals">Rentals</option>
        <option value="fittings">Fittings</option>
        <option value="pending">Pending rentals</option>
        <option value="confirmed">Confirmed rentals</option>
      </select>
      <button class="btn secondary" onclick={onRefresh}>Refresh</button>
      <button class="btn" onclick={() => downloadBookingsCsv(bookings)}>Export CSV</button>
    </div>
  </div>

  {#if !isMobile}
  <!-- Desktop/tablet: full table -->
  <div class="table-wrap">
    <table>
      <thead>
        <tr>
          <th>Customer</th>
          <th>Request</th>
          <th>Rental dates</th>
          <th>Uploads</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        {#each shown as x (x.id)}
          {@const isFit = x.type === "Fitting"}
          <tr>
            <td>
              <b>{x.name}</b>
              <small>{x.phone}</small>
              <small>{x.address}</small>
            </td>
            <td>
              <b>{isFit ? "Fitting request" : `Rental · ${x.fulfillment}`}</b>
              <small>{x.dress}</small>
              {#if x.fittingRequested}
                <small>Also requested fitting: {x.fittingDate} {x.fittingTime}</small>
              {/if}
              <small>{x.notes}</small>
            </td>
            <td>
              {#if isFit}
                Fitting: {x.fittingDate}
                <small>{x.fittingTime}</small>
              {:else}
                Pickup: {x.pickupDate}
                <small>Event: {x.eventDate}</small>
                <small>Return: {x.returnDate}</small>
                <BookingTimeEditor
                  pickupTime={x.pickupTime}
                  returnTime={x.returnTime}
                  slots={TIME_SLOTS}
                  saving={savingTimeIds.has(x.id)}
                  onSave={(pickupTime, returnTime) => saveTimes(x, pickupTime, returnTime)}
                />
              {/if}
            </td>
            <td>
              {#if x.validIdUrl}
                <a href={x.validIdUrl} target="_blank" rel="noopener">Valid ID</a>
              {:else}
                —
              {/if}
              {#if x.paymentProofUrl}
                <small><a href={x.paymentProofUrl} target="_blank" rel="noopener">Payment proof</a></small>
              {/if}
            </td>
            <td>
              <select
                class="status-select"
                disabled={pendingIds.has(x.id)}
                value={x.status}
                onchange={(e) => changeStatus(x.id, e.target.value)}
              >
                {#each (isFit ? FITTING_OPTIONS : RENTAL_OPTIONS) as opt (opt)}
                  <option value={opt}>{opt}</option>
                {/each}
              </select>
              {#if x.calendarEventId}<small>Calendar added ✓</small>{/if}
            </td>
            <td>
              <button
                class="btn danger"
                disabled={deletingIds.has(x.id)}
                onclick={() => handleDelete(x)}
              >
                {deletingIds.has(x.id) ? "Deleting…" : "Delete"}
              </button>
            </td>
          </tr>
        {/each}
      </tbody>
    </table>
  </div>
  {:else}
  <!-- Mobile: stacked cards, no horizontal scrolling at all -->
  <div class="card-list">
    {#each shown as x (x.id)}
      {@const isFit = x.type === "Fitting"}
      <div class="booking-card">
        <div class="card-top">
          <div>
            <b>{x.name}</b>
            <small>{x.phone}</small>
          </div>
          <span class="type-badge" class:fitting={isFit}>{isFit ? "Fitting" : `Rental · ${x.fulfillment}`}</span>
        </div>

        <div class="card-row">
          <span class="label">Dress</span>
          <span>{x.dress}</span>
        </div>

        {#if isFit}
          <div class="card-row">
            <span class="label">Fitting</span>
            <span>{x.fittingDate} · {x.fittingTime}</span>
          </div>
        {:else}
          <div class="card-row">
            <span class="label">Dates</span>
            <span>Pickup {x.pickupDate} · Event {x.eventDate} · Return {x.returnDate}</span>
            <BookingTimeEditor
              pickupTime={x.pickupTime}
              returnTime={x.returnTime}
              slots={TIME_SLOTS}
              saving={savingTimeIds.has(x.id)}
              onSave={(pickupTime, returnTime) => saveTimes(x, pickupTime, returnTime)}
            />
          </div>
          <div class="card-row">
            <span class="label">Address</span>
            <span>{x.address}</span>
          </div>
          {#if x.fittingRequested}
            <div class="card-row">
              <span class="label">Also requested</span>
              <span>Fitting on {x.fittingDate} {x.fittingTime}</span>
            </div>
          {/if}
        {/if}

        {#if x.notes}
          <div class="card-row">
            <span class="label">Notes</span>
            <span>{x.notes}</span>
          </div>
        {/if}

        {#if x.validIdUrl || x.paymentProofUrl}
          <div class="card-row uploads">
            {#if x.validIdUrl}
              <a href={x.validIdUrl} target="_blank" rel="noopener">Valid ID</a>
            {/if}
            {#if x.paymentProofUrl}
              <a href={x.paymentProofUrl} target="_blank" rel="noopener">Payment proof</a>
            {/if}
          </div>
        {/if}

        <div class="card-actions">
          <select
            class="status-select"
            disabled={pendingIds.has(x.id)}
            value={x.status}
            onchange={(e) => changeStatus(x.id, e.target.value)}
          >
            {#each (isFit ? FITTING_OPTIONS : RENTAL_OPTIONS) as opt (opt)}
              <option value={opt}>{opt}</option>
            {/each}
          </select>
          <button class="btn danger" disabled={deletingIds.has(x.id)} onclick={() => handleDelete(x)}>
            {deletingIds.has(x.id) ? "Deleting…" : "Delete"}
          </button>
        </div>
      </div>
    {/each}
  </div>
  {/if}

  {#if !shown.length}
    <div class="empty">No requests yet.</div>
  {/if}
</section>

<style>
  .panel {
    background: white;
    border: 1px solid var(--line);
    border-radius: 14px;
    padding: 19px;
    margin-bottom: 18px;
  }
  .panel-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
    flex-wrap: wrap;
  }
  .panel h2 {
    font: 22px Georgia, serif;
    font-weight: 400;
    margin: 0;
  }
  .tools {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
  }
  .field {
    border: 1px solid var(--line);
    background: #fff;
    border-radius: 8px;
    padding: 9px 11px;
    color: var(--ink);
    min-width: 130px;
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
  .btn.danger {
    background: #f5e3e3;
    color: #9a3e3e;
    padding: 7px 11px;
    font-size: 12px;
  }
  .btn:disabled {
    opacity: 0.6;
    cursor: wait;
  }

  /* --- Desktop/tablet table --- */
  .table-wrap {
    overflow-x: auto;
    overflow-y: hidden;
    -webkit-overflow-scrolling: touch;
    overscroll-behavior-x: contain;
  }
  table {
    width: 100%;
    border-collapse: collapse;
    min-width: 980px;
  }
  th {
    text-align: left;
    color: var(--muted);
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    padding: 10px;
    border-bottom: 1px solid var(--line);
  }
  td {
    padding: 12px 10px;
    border-bottom: 1px solid #f1ece7;
    vertical-align: top;
  }
  td small {
    display: block;
    color: var(--muted);
    font-size: 11px;
  }
  .status-select {
    border: 1px solid var(--line);
    border-radius: 7px;
    padding: 7px;
    background: #fff;
    max-width: 165px;
  }
  a {
    color: #8a615f;
  }

  /* --- Mobile cards --- */
  .card-list {
    display: flex;
    flex-direction: column;
    gap: 12px;
  }
  .booking-card {
    border: 1px solid var(--line);
    border-radius: 12px;
    padding: 14px;
  }
  .card-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 10px;
    margin-bottom: 10px;
  }
  .card-top b {
    display: block;
    font-size: 15px;
  }
  .card-top small {
    display: block;
    color: var(--muted);
    font-size: 12px;
    margin-top: 2px;
  }
  .type-badge {
    flex-shrink: 0;
    border: 1px solid var(--line);
    border-radius: 999px;
    padding: 5px 10px;
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.04em;
    color: var(--muted);
    white-space: nowrap;
  }
  .type-badge.fitting {
    background: #f3eaf1;
    color: #7a5570;
    border-color: #e7d7e3;
  }
  .card-row {
    display: flex;
    flex-direction: column;
    gap: 2px;
    font-size: 13px;
    padding: 7px 0;
    border-top: 1px solid #f1ece7;
  }
  .card-row .label {
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    color: var(--muted);
  }
  .card-row.uploads {
    flex-direction: row;
    gap: 14px;
    flex-wrap: wrap;
  }
  .card-row.uploads a {
    font-size: 12px;
  }
  .card-actions {
    display: flex;
    gap: 8px;
    margin-top: 10px;
    padding-top: 10px;
    border-top: 1px solid #f1ece7;
  }
  .card-actions .status-select {
    flex: 1;
    max-width: none;
  }

  .empty {
    padding: 28px;
    text-align: center;
    color: var(--muted);
  }

  @media (max-width: 768px) {
    .panel {
      padding: 14px;
    }
  }
</style>
